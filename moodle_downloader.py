#!/usr/bin/env python3
"""
Moodle eCampus Downloader
Downloads ALL content from Moodle courses including:
- PDF files
- PowerPoint presentations
- Word documents
- Videos
- Images
- Any other resources
"""

import urllib.request
import urllib.parse
import http.cookiejar
import re
import json
import os
import ssl
from datetime import datetime

# Disable SSL verification
ssl._create_default_https_context = ssl._create_unverified_context


class MoodleDownloader:
    def __init__(self, base_url, username, password, download_dir):
        self.base_url = base_url.rstrip('/')
        self.username = username
        self.password = password
        self.download_dir = download_dir
        self.sesskey = None
        self.userid = None

        # Create download directory
        os.makedirs(download_dir, exist_ok=True)

        # Setup session
        self.cookie_jar = http.cookiejar.CookieJar()
        self.opener = urllib.request.build_opener(
            urllib.request.HTTPCookieProcessor(self.cookie_jar)
        )
        self.opener.addheaders = [
            ('User-Agent', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36')
        ]

        # Track downloaded files
        self.downloaded_files = []
        self.failed_downloads = []

    def fetch(self, url, data=None, json_data=None):
        """Fetch a URL"""
        try:
            headers = {}
            if json_data:
                data = json.dumps(json_data).encode('utf-8')
                headers['Content-Type'] = 'application/json'
            elif data:
                data = urllib.parse.urlencode(data).encode('utf-8')

            request = urllib.request.Request(url, data, headers)
            response = self.opener.open(request, timeout=60)
            return response.read().decode('utf-8', errors='ignore')
        except Exception as e:
            return ""

    def fetch_binary(self, url):
        """Fetch binary content (for files)"""
        try:
            request = urllib.request.Request(url)
            response = self.opener.open(request, timeout=120)
            return response.read(), response.headers
        except Exception as e:
            print(f"    Error downloading: {e}")
            return None, None

    def login(self):
        """Login to Moodle"""
        print(f"Logging into {self.base_url}...")

        login_url = f"{self.base_url}/login/index.php"
        html = self.fetch(login_url)

        if not html:
            return False

        token_match = re.search(r'name="logintoken"\s+value="([^"]+)"', html)
        login_token = token_match.group(1) if token_match else ''

        login_data = {
            'username': self.username,
            'password': self.password,
            'logintoken': login_token,
            'anchor': ''
        }
        html = self.fetch(login_url, login_data)

        sesskey_match = re.search(r'"sesskey":"([^"]+)"', html)
        if sesskey_match:
            self.sesskey = sesskey_match.group(1)

        userid_match = re.search(r'data-userid="(\d+)"', html)
        if userid_match:
            self.userid = userid_match.group(1)

        if self.sesskey:
            print(f"Login successful! User ID: {self.userid}")
            return True
        return False

    def call_ajax(self, method, args):
        """Call Moodle AJAX API"""
        url = f"{self.base_url}/lib/ajax/service.php?sesskey={self.sesskey}&info={method}"
        payload = [{"index": 0, "methodname": method, "args": args}]
        result = self.fetch(url, json_data=payload)
        try:
            data = json.loads(result)
            if data and len(data) > 0:
                if 'data' in data[0]:
                    return data[0]['data']
                elif 'error' not in data[0]:
                    return data[0]
        except:
            pass
        return None

    def get_courses(self):
        """Get enrolled courses"""
        print("\nFetching courses...")

        result = self.call_ajax("core_course_get_enrolled_courses_by_timeline_classification", {
            "offset": 0, "limit": 0, "classification": "all",
            "sort": "fullname", "customfieldname": "", "customfieldvalue": ""
        })

        courses = []
        if result and 'courses' in result:
            for course in result['courses']:
                courses.append({
                    'id': course.get('id'),
                    'name': course.get('fullname', 'Unknown'),
                    'shortname': course.get('shortname', '')
                })

        print(f"Found {len(courses)} courses")
        return courses

    def sanitize_filename(self, name):
        """Make filename safe"""
        # Remove invalid characters
        name = re.sub(r'[<>:"/\\|?*]', '_', name)
        name = re.sub(r'\s+', ' ', name).strip()
        return name[:200]  # Limit length

    def get_filename_from_headers(self, headers, url):
        """Extract filename from headers or URL"""
        # Try Content-Disposition header
        cd = headers.get('Content-Disposition', '')
        if cd:
            match = re.search(r'filename[*]?=["\']?([^"\';]+)', cd)
            if match:
                filename = match.group(1)
                # Handle URL encoded filenames
                try:
                    filename = urllib.parse.unquote(filename)
                except:
                    pass
                return self.sanitize_filename(filename)

        # Try to get from URL
        parsed = urllib.parse.urlparse(url)
        path = urllib.parse.unquote(parsed.path)
        if '/' in path:
            filename = path.split('/')[-1]
            if '.' in filename:
                return self.sanitize_filename(filename)

        return None

    def download_file(self, url, course_dir, fallback_name=None):
        """Download a file"""
        try:
            content, headers = self.fetch_binary(url)
            if not content:
                return None

            # Get filename
            filename = self.get_filename_from_headers(headers, url)
            if not filename and fallback_name:
                # Try to guess extension from content type
                content_type = headers.get('Content-Type', '')
                ext = ''
                if 'pdf' in content_type:
                    ext = '.pdf'
                elif 'powerpoint' in content_type or 'presentation' in content_type:
                    ext = '.pptx'
                elif 'word' in content_type or 'document' in content_type:
                    ext = '.docx'
                elif 'video' in content_type:
                    ext = '.mp4'
                elif 'image' in content_type:
                    ext = '.jpg'
                elif 'text/html' in content_type:
                    ext = '.html'
                filename = self.sanitize_filename(fallback_name) + ext

            if not filename:
                filename = f"file_{hash(url) % 100000}"

            filepath = os.path.join(course_dir, filename)

            # Handle duplicates
            base, ext = os.path.splitext(filepath)
            counter = 1
            while os.path.exists(filepath):
                filepath = f"{base}_{counter}{ext}"
                counter += 1

            with open(filepath, 'wb') as f:
                f.write(content)

            return filepath
        except Exception as e:
            print(f"    Download error: {e}")
            return None

    def extract_files_from_page(self, html):
        """Extract file URLs from HTML"""
        files = []

        # Pattern for pluginfile.php (main file storage)
        pluginfile_pattern = r'href="([^"]*pluginfile\.php[^"]*)"'
        for match in re.finditer(pluginfile_pattern, html):
            url = match.group(1)
            url = url.replace('&amp;', '&')
            if url not in [f['url'] for f in files]:
                files.append({'url': url, 'name': None})

        # Pattern for mod/resource/view.php (resources)
        resource_pattern = r'href="([^"]*mod/resource/view\.php\?id=\d+)"[^>]*>([^<]+)'
        for match in re.finditer(resource_pattern, html):
            url, name = match.groups()
            url = url.replace('&amp;', '&')
            files.append({'url': url, 'name': name.strip(), 'type': 'resource'})

        # Direct file links
        direct_pattern = r'href="([^"]+\.(pdf|pptx?|docx?|xlsx?|zip|mp4|mp3|jpg|png|gif))"'
        for match in re.finditer(direct_pattern, html, re.IGNORECASE):
            url = match.group(1)
            if not url.startswith('http'):
                url = self.base_url + url
            url = url.replace('&amp;', '&')
            if url not in [f['url'] for f in files]:
                files.append({'url': url, 'name': None})

        return files

    def download_resource(self, resource_url, course_dir, name):
        """Download a Moodle resource (follows redirect to actual file)"""
        html = self.fetch(resource_url)
        if not html:
            return None

        # Check if it's a direct download or has embedded files
        files = self.extract_files_from_page(html)

        downloaded = []
        for file_info in files:
            filepath = self.download_file(file_info['url'], course_dir, file_info.get('name') or name)
            if filepath:
                downloaded.append(filepath)

        # If no files found, try to follow redirect
        if not downloaded:
            # Check for redirect in HTML
            redirect_match = re.search(r'content="0;url=([^"]+)"', html)
            if redirect_match:
                redirect_url = redirect_match.group(1).replace('&amp;', '&')
                filepath = self.download_file(redirect_url, course_dir, name)
                if filepath:
                    downloaded.append(filepath)

        return downloaded

    def download_folder(self, folder_url, course_dir, folder_name):
        """Download all files from a folder"""
        html = self.fetch(folder_url)
        if not html:
            return []

        # Create subfolder
        folder_dir = os.path.join(course_dir, self.sanitize_filename(folder_name))
        os.makedirs(folder_dir, exist_ok=True)

        files = self.extract_files_from_page(html)
        downloaded = []

        for file_info in files:
            filepath = self.download_file(file_info['url'], folder_dir, file_info.get('name'))
            if filepath:
                downloaded.append(filepath)

        return downloaded

    def download_page_content(self, page_url, course_dir, page_name):
        """Download page content and any embedded files"""
        html = self.fetch(page_url)
        if not html:
            return []

        downloaded = []

        # Extract and download embedded files
        files = self.extract_files_from_page(html)
        for file_info in files:
            filepath = self.download_file(file_info['url'], course_dir, file_info.get('name'))
            if filepath:
                downloaded.append(filepath)

        # Also save the page content as HTML
        content_match = re.search(r'<div[^>]*role="main"[^>]*>(.*?)</div>\s*<aside', html, re.DOTALL)
        if content_match:
            page_content = content_match.group(1)
            page_file = os.path.join(course_dir, self.sanitize_filename(page_name) + '.html')
            with open(page_file, 'w', encoding='utf-8') as f:
                f.write(f"<html><head><title>{page_name}</title></head><body>{page_content}</body></html>")
            downloaded.append(page_file)

        return downloaded

    def download_course(self, course):
        """Download all content from a course"""
        course_id = course['id']
        course_name = self.sanitize_filename(course['name'])
        course_dir = os.path.join(self.download_dir, course_name)
        os.makedirs(course_dir, exist_ok=True)

        print(f"\n{'='*50}")
        print(f"DOWNLOADING: {course['name']}")
        print(f"{'='*50}")

        # Get course page
        html = self.fetch(f"{self.base_url}/course/view.php?id={course_id}")

        # Find all activities
        activities = []

        # Resources (files)
        for match in re.finditer(r'href="([^"]*mod/resource/view\.php\?id=(\d+))"[^>]*>([^<]*)', html):
            url, aid, name = match.groups()
            activities.append({'type': 'resource', 'url': url, 'id': aid, 'name': name.strip()})

        # Folders
        for match in re.finditer(r'href="([^"]*mod/folder/view\.php\?id=(\d+))"[^>]*>([^<]*)', html):
            url, aid, name = match.groups()
            activities.append({'type': 'folder', 'url': url, 'id': aid, 'name': name.strip()})

        # Pages
        for match in re.finditer(r'href="([^"]*mod/page/view\.php\?id=(\d+))"[^>]*>([^<]*)', html):
            url, aid, name = match.groups()
            activities.append({'type': 'page', 'url': url, 'id': aid, 'name': name.strip()})

        # URLs/Links
        for match in re.finditer(r'href="([^"]*mod/url/view\.php\?id=(\d+))"[^>]*>([^<]*)', html):
            url, aid, name = match.groups()
            activities.append({'type': 'url', 'url': url, 'id': aid, 'name': name.strip()})

        # Direct pluginfile links
        for match in re.finditer(r'href="([^"]*pluginfile\.php[^"]*)"', html):
            url = match.group(1).replace('&amp;', '&')
            activities.append({'type': 'direct', 'url': url, 'name': None})

        # Remove duplicates
        seen = set()
        unique_activities = []
        for act in activities:
            key = act.get('id') or act['url']
            if key not in seen:
                seen.add(key)
                unique_activities.append(act)

        print(f"Found {len(unique_activities)} items to download")

        # Download each activity
        for i, activity in enumerate(unique_activities, 1):
            act_type = activity['type']
            act_name = activity.get('name') or f"item_{i}"
            act_url = activity['url']

            if not act_url.startswith('http'):
                act_url = self.base_url + act_url
            act_url = act_url.replace('&amp;', '&')

            print(f"  [{i}/{len(unique_activities)}] {act_type.upper()}: {act_name[:50]}...")

            try:
                if act_type == 'resource':
                    files = self.download_resource(act_url, course_dir, act_name)
                    if files:
                        self.downloaded_files.extend(files)
                        print(f"    Downloaded: {len(files)} file(s)")

                elif act_type == 'folder':
                    files = self.download_folder(act_url, course_dir, act_name)
                    if files:
                        self.downloaded_files.extend(files)
                        print(f"    Downloaded: {len(files)} file(s)")

                elif act_type == 'page':
                    files = self.download_page_content(act_url, course_dir, act_name)
                    if files:
                        self.downloaded_files.extend(files)
                        print(f"    Saved: {len(files)} file(s)")

                elif act_type == 'direct':
                    filepath = self.download_file(act_url, course_dir, act_name)
                    if filepath:
                        self.downloaded_files.append(filepath)
                        print(f"    Downloaded: {os.path.basename(filepath)}")

                elif act_type == 'url':
                    # Save external URL to a text file
                    html = self.fetch(act_url)
                    url_match = re.search(r'content="0;url=([^"]+)"', html)
                    if url_match:
                        external_url = url_match.group(1)
                        url_file = os.path.join(course_dir, self.sanitize_filename(act_name) + '_link.txt')
                        with open(url_file, 'w') as f:
                            f.write(f"External Link: {external_url}\n")
                        self.downloaded_files.append(url_file)
                        print(f"    Saved link: {act_name}")

            except Exception as e:
                print(f"    Error: {e}")
                self.failed_downloads.append({'name': act_name, 'url': act_url, 'error': str(e)})

        return course_dir

    def create_summary(self):
        """Create a summary report"""
        summary_file = os.path.join(self.download_dir, 'download_summary.txt')

        with open(summary_file, 'w', encoding='utf-8') as f:
            f.write("=" * 60 + "\n")
            f.write("MOODLE DOWNLOAD SUMMARY\n")
            f.write(f"Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
            f.write(f"User: {self.username}\n")
            f.write("=" * 60 + "\n\n")

            f.write(f"Total files downloaded: {len(self.downloaded_files)}\n")
            f.write(f"Failed downloads: {len(self.failed_downloads)}\n\n")

            f.write("DOWNLOADED FILES:\n")
            f.write("-" * 40 + "\n")
            for filepath in self.downloaded_files:
                rel_path = os.path.relpath(filepath, self.download_dir)
                f.write(f"  {rel_path}\n")

            if self.failed_downloads:
                f.write("\n\nFAILED DOWNLOADS:\n")
                f.write("-" * 40 + "\n")
                for fail in self.failed_downloads:
                    f.write(f"  {fail['name']}: {fail['error']}\n")

        return summary_file


def main():
    # Configuration
    MOODLE_URL = "https://ecampus.npcj.edu.jm"
    USERNAME = "dwayne.aitken"
    PASSWORD = "D@a42214221"
    DOWNLOAD_DIR = os.path.expanduser("~/moodle-reader/downloads")

    print("=" * 50)
    print("MOODLE CONTENT DOWNLOADER")
    print("=" * 50)
    print(f"Download directory: {DOWNLOAD_DIR}\n")

    # Create downloader
    downloader = MoodleDownloader(MOODLE_URL, USERNAME, PASSWORD, DOWNLOAD_DIR)

    # Login
    if not downloader.login():
        print("Login failed!")
        return

    # Get courses
    courses = downloader.get_courses()

    # Download all courses
    for course in courses:
        downloader.download_course(course)

    # Create summary
    summary = downloader.create_summary()

    print("\n" + "=" * 50)
    print("DOWNLOAD COMPLETE!")
    print("=" * 50)
    print(f"Total files: {len(downloader.downloaded_files)}")
    print(f"Failed: {len(downloader.failed_downloads)}")
    print(f"Location: {DOWNLOAD_DIR}")
    print(f"Summary: {summary}")


if __name__ == "__main__":
    main()
