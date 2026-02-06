#!/usr/bin/env python3
"""
Download JCF Course content organized by Clusters
"""

import urllib.request
import urllib.parse
import http.cookiejar
import re
import json
import os
import ssl
from datetime import datetime

ssl._create_default_https_context = ssl._create_unverified_context


class ClusterDownloader:
    def __init__(self, base_url, username, password, download_dir):
        self.base_url = base_url.rstrip('/')
        self.username = username
        self.password = password
        self.download_dir = download_dir
        self.sesskey = None
        self.userid = None

        os.makedirs(download_dir, exist_ok=True)

        self.cookie_jar = http.cookiejar.CookieJar()
        self.opener = urllib.request.build_opener(
            urllib.request.HTTPCookieProcessor(self.cookie_jar)
        )
        self.opener.addheaders = [
            ('User-Agent', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36')
        ]

        self.downloaded = []

    def fetch(self, url, data=None, json_data=None):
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
            print(f"Error: {e}")
            return ""

    def fetch_binary(self, url):
        try:
            request = urllib.request.Request(url)
            response = self.opener.open(request, timeout=120)
            return response.read(), response.headers
        except Exception as e:
            return None, None

    def login(self):
        print(f"Logging into {self.base_url}...")
        login_url = f"{self.base_url}/login/index.php"
        html = self.fetch(login_url)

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
            print("Login successful!")
            return True
        return False

    def sanitize(self, name):
        name = re.sub(r'[<>:"/\\|?*]', '_', name)
        return name.strip()[:150]

    def get_filename(self, headers, url, fallback):
        cd = headers.get('Content-Disposition', '') if headers else ''
        if cd:
            match = re.search(r'filename[*]?=["\']?([^"\';]+)', cd)
            if match:
                return self.sanitize(urllib.parse.unquote(match.group(1)))

        parsed = urllib.parse.urlparse(url)
        path = urllib.parse.unquote(parsed.path)
        if '/' in path:
            filename = path.split('/')[-1]
            if '.' in filename and len(filename) > 3:
                return self.sanitize(filename)

        return self.sanitize(fallback) if fallback else "file"

    def download_file(self, url, save_dir, fallback_name=None):
        content, headers = self.fetch_binary(url)
        if not content or len(content) < 100:
            return None

        # Skip favicon files
        content_type = headers.get('Content-Type', '') if headers else ''
        if 'icon' in content_type or len(content) < 1000:
            return None

        filename = self.get_filename(headers, url, fallback_name)

        # Add extension if missing
        if '.' not in filename:
            if 'pdf' in content_type:
                filename += '.pdf'
            elif 'video' in content_type:
                filename += '.mp4'
            elif 'image' in content_type:
                filename += '.jpg'
            elif 'powerpoint' in content_type or 'presentation' in content_type:
                filename += '.pptx'
            elif 'word' in content_type:
                filename += '.docx'

        filepath = os.path.join(save_dir, filename)

        # Avoid duplicates
        if os.path.exists(filepath):
            base, ext = os.path.splitext(filepath)
            i = 1
            while os.path.exists(filepath):
                filepath = f"{base}_{i}{ext}"
                i += 1

        with open(filepath, 'wb') as f:
            f.write(content)

        return filepath

    def extract_files(self, html):
        files = []

        # Pluginfile links
        for match in re.finditer(r'href="([^"]*pluginfile\.php[^"]*)"', html):
            url = match.group(1).replace('&amp;', '&')
            if url not in files:
                files.append(url)

        return files

    def download_resource_page(self, url, save_dir, name):
        """Download files from a resource/page"""
        html = self.fetch(url)
        if not html:
            return []

        downloaded = []
        files = self.extract_files(html)

        for file_url in files:
            if not file_url.startswith('http'):
                file_url = self.base_url + file_url

            filepath = self.download_file(file_url, save_dir, name)
            if filepath:
                downloaded.append(filepath)
                print(f"      Downloaded: {os.path.basename(filepath)}")

        # Check for redirect to direct file
        redirect_match = re.search(r'content="0;url=([^"]+)"', html)
        if redirect_match and not downloaded:
            redirect_url = redirect_match.group(1).replace('&amp;', '&')
            filepath = self.download_file(redirect_url, save_dir, name)
            if filepath:
                downloaded.append(filepath)
                print(f"      Downloaded: {os.path.basename(filepath)}")

        return downloaded

    def download_folder_content(self, url, save_dir):
        """Download all files from a folder"""
        html = self.fetch(url)
        if not html:
            return []

        downloaded = []
        files = self.extract_files(html)

        for file_url in files:
            if not file_url.startswith('http'):
                file_url = self.base_url + file_url

            filepath = self.download_file(file_url, save_dir, None)
            if filepath:
                downloaded.append(filepath)
                print(f"      Downloaded: {os.path.basename(filepath)}")

        return downloaded

    def save_page_text(self, url, save_dir, name):
        """Save page content as text file"""
        html = self.fetch(url)
        if not html:
            return None

        # Extract main content
        content_match = re.search(r'<div[^>]*role="main"[^>]*>(.*?)</div>\s*(?:<aside|<footer)', html, re.DOTALL)
        if content_match:
            content = content_match.group(1)
            # Remove HTML tags for text version
            text = re.sub(r'<[^>]+>', ' ', content)
            text = re.sub(r'\s+', ' ', text).strip()

            if len(text) > 50:  # Only save if there's actual content
                filepath = os.path.join(save_dir, self.sanitize(name) + '.txt')
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(f"=== {name} ===\n\n")
                    f.write(text)
                print(f"      Saved: {os.path.basename(filepath)}")
                return filepath

        return None

    def download_jcf_course(self):
        """Download JCF course organized by clusters"""
        course_id = 101  # JCF course ID
        course_dir = os.path.join(self.download_dir, "JCF_Driving_Course")
        os.makedirs(course_dir, exist_ok=True)

        print(f"\nFetching JCF course structure...")

        # Get course page
        html = self.fetch(f"{self.base_url}/course/view.php?id={course_id}")

        # Parse sections/clusters
        # Look for section structure
        sections = []

        # Find all sections with their content
        section_pattern = r'<li[^>]*id="section-(\d+)"[^>]*>.*?<h3[^>]*class="[^"]*sectionname[^"]*"[^>]*>([^<]*)</h3>(.*?)</li>'

        for match in re.finditer(section_pattern, html, re.DOTALL | re.IGNORECASE):
            section_id, section_name, section_content = match.groups()
            section_name = section_name.strip()
            if section_name:
                sections.append({
                    'id': section_id,
                    'name': section_name,
                    'content': section_content
                })

        # If sections not found with that pattern, try alternative
        if not sections:
            # Try to find sections by aria-label
            section_blocks = re.findall(r'aria-label="([^"]*(?:General|Cluster|Section|OTHER|Evaluation)[^"]*)"', html, re.IGNORECASE)

            print(f"Found sections: {section_blocks}")

            # Get the full course content and split by sections
            # For now, let's get all activities and organize them

        # Get all activities from the course
        activities = []

        # Resources
        for match in re.finditer(r'href="([^"]*mod/resource/view\.php\?id=(\d+))"[^>]*>([^<]*)', html):
            url, aid, name = match.groups()
            if name.strip():
                activities.append({'type': 'resource', 'url': url.replace('&amp;', '&'), 'name': name.strip()})

        # Folders
        for match in re.finditer(r'href="([^"]*mod/folder/view\.php\?id=(\d+))"[^>]*>([^<]*)', html):
            url, aid, name = match.groups()
            if name.strip():
                activities.append({'type': 'folder', 'url': url.replace('&amp;', '&'), 'name': name.strip()})

        # Pages
        for match in re.finditer(r'href="([^"]*mod/page/view\.php\?id=(\d+))"[^>]*>([^<]*)', html):
            url, aid, name = match.groups()
            if name.strip():
                activities.append({'type': 'page', 'url': url.replace('&amp;', '&'), 'name': name.strip()})

        # Quizzes
        for match in re.finditer(r'href="([^"]*mod/quiz/view\.php\?id=(\d+))"[^>]*>([^<]*)', html):
            url, aid, name = match.groups()
            if name.strip():
                activities.append({'type': 'quiz', 'url': url.replace('&amp;', '&'), 'name': name.strip()})

        # Try to get section names from the page
        section_names = re.findall(r'aria-label="Go to section ([^"]+)"', html)

        print(f"\nSections found: {section_names}")
        print(f"Activities found: {len(activities)}")

        # Create folders for each section
        for section in section_names:
            section_dir = os.path.join(course_dir, self.sanitize(section))
            os.makedirs(section_dir, exist_ok=True)

        # Download all activities to General folder for now
        # (Since we can't easily map activities to sections from the HTML)
        general_dir = os.path.join(course_dir, "All_Content")
        os.makedirs(general_dir, exist_ok=True)

        print(f"\nDownloading {len(activities)} items...")

        for i, activity in enumerate(activities, 1):
            act_type = activity['type']
            act_name = activity['name']
            act_url = activity['url']

            if not act_url.startswith('http'):
                act_url = self.base_url + act_url

            print(f"\n  [{i}/{len(activities)}] {act_type.upper()}: {act_name}")

            if act_type == 'resource':
                files = self.download_resource_page(act_url, general_dir, act_name)
                self.downloaded.extend(files)

            elif act_type == 'folder':
                folder_dir = os.path.join(general_dir, self.sanitize(act_name))
                os.makedirs(folder_dir, exist_ok=True)
                files = self.download_folder_content(act_url, folder_dir)
                self.downloaded.extend(files)

            elif act_type == 'page':
                # Download any files on the page
                files = self.download_resource_page(act_url, general_dir, act_name)
                self.downloaded.extend(files)
                # Also save the text content
                filepath = self.save_page_text(act_url, general_dir, act_name)
                if filepath:
                    self.downloaded.append(filepath)

            elif act_type == 'quiz':
                # Save quiz info
                quiz_html = self.fetch(act_url)
                if quiz_html:
                    # Extract quiz details
                    quiz_info = f"Quiz: {act_name}\nURL: {act_url}\n"

                    # Try to get quiz description
                    desc_match = re.search(r'<div[^>]*class="[^"]*description[^"]*"[^>]*>(.*?)</div>', quiz_html, re.DOTALL)
                    if desc_match:
                        desc_text = re.sub(r'<[^>]+>', ' ', desc_match.group(1))
                        quiz_info += f"\nDescription:\n{desc_text.strip()}\n"

                    filepath = os.path.join(general_dir, self.sanitize(act_name) + '_quiz.txt')
                    with open(filepath, 'w', encoding='utf-8') as f:
                        f.write(quiz_info)
                    print(f"      Saved quiz info")
                    self.downloaded.append(filepath)

        return course_dir


def main():
    MOODLE_URL = "https://ecampus.npcj.edu.jm"
    USERNAME = "dwayne.aitken"
    PASSWORD = "D@a42214221"
    DOWNLOAD_DIR = os.path.expanduser("~/moodle-reader/downloads")

    print("=" * 50)
    print("JCF COURSE CLUSTER DOWNLOADER")
    print("=" * 50)

    downloader = ClusterDownloader(MOODLE_URL, USERNAME, PASSWORD, DOWNLOAD_DIR)

    if not downloader.login():
        print("Login failed!")
        return

    course_dir = downloader.download_jcf_course()

    print("\n" + "=" * 50)
    print("DOWNLOAD COMPLETE!")
    print("=" * 50)
    print(f"Files downloaded: {len(downloader.downloaded)}")
    print(f"Location: {course_dir}")

    # List what was downloaded
    print("\nDownloaded files:")
    for f in downloader.downloaded:
        print(f"  - {os.path.basename(f)}")


if __name__ == "__main__":
    main()
