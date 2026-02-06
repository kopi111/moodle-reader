#!/usr/bin/env python3
"""
Download JCF Course content organized by Clusters
"""

import urllib.request
import urllib.parse
import http.cookiejar
import re
import os
import ssl
from datetime import datetime

ssl._create_default_https_context = ssl._create_unverified_context


class JCFDownloader:
    def __init__(self, base_url, username, password, download_dir):
        self.base_url = base_url.rstrip('/')
        self.username = username
        self.password = password
        self.download_dir = download_dir

        os.makedirs(download_dir, exist_ok=True)

        self.cookie_jar = http.cookiejar.CookieJar()
        self.opener = urllib.request.build_opener(
            urllib.request.HTTPCookieProcessor(self.cookie_jar)
        )
        self.opener.addheaders = [
            ('User-Agent', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36')
        ]

        self.downloaded = []
        self.summary = []

    def fetch(self, url, data=None):
        try:
            if data:
                data = urllib.parse.urlencode(data).encode('utf-8')
            request = urllib.request.Request(url, data)
            response = self.opener.open(request, timeout=60)
            return response.read().decode('utf-8', errors='ignore')
        except Exception as e:
            return ""

    def fetch_binary(self, url):
        try:
            request = urllib.request.Request(url)
            response = self.opener.open(request, timeout=180)
            return response.read(), response.headers
        except:
            return None, None

    def login(self):
        print("Logging in...")
        html = self.fetch(f"{self.base_url}/login/index.php")
        token_match = re.search(r'name="logintoken"\s+value="([^"]+)"', html)
        login_token = token_match.group(1) if token_match else ''

        html = self.fetch(f"{self.base_url}/login/index.php", {
            'username': self.username,
            'password': self.password,
            'logintoken': login_token
        })

        if 'logout' in html.lower():
            print("Login successful!")
            return True
        return False

    def sanitize(self, name):
        name = re.sub(r'[<>:"/\\|?*]', '_', name)
        return name.strip()[:150]

    def get_filename(self, headers, url, fallback):
        if headers:
            cd = headers.get('Content-Disposition', '')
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
        if not content:
            return None

        # Skip tiny files (favicons etc)
        if len(content) < 500:
            return None

        filename = self.get_filename(headers, url, fallback_name)

        # Add extension based on content type
        content_type = headers.get('Content-Type', '') if headers else ''
        if '.' not in filename:
            if 'pdf' in content_type:
                filename += '.pdf'
            elif 'video' in content_type:
                filename += '.mp4'
            elif 'zip' in content_type:
                filename += '.zip'
            elif 'powerpoint' in content_type:
                filename += '.pptx'

        filepath = os.path.join(save_dir, filename)

        # Handle duplicates
        if os.path.exists(filepath):
            base, ext = os.path.splitext(filepath)
            i = 1
            while os.path.exists(filepath):
                filepath = f"{base}_{i}{ext}"
                i += 1

        with open(filepath, 'wb') as f:
            f.write(content)

        size = len(content)
        size_str = f"{size/1024/1024:.1f}MB" if size > 1024*1024 else f"{size/1024:.0f}KB"
        return filepath, size_str

    def extract_pluginfiles(self, html):
        files = []
        for match in re.finditer(r'href="([^"]*pluginfile\.php[^"]*)"', html):
            url = match.group(1).replace('&amp;', '&')
            if url not in files:
                files.append(url)
        return files

    def download_section(self, section_num, section_name, save_dir):
        """Download all content from a section"""
        print(f"\n{'='*50}")
        print(f"SECTION {section_num}: {section_name}")
        print(f"{'='*50}")

        os.makedirs(save_dir, exist_ok=True)
        section_summary = []

        # Get section page
        html = self.fetch(f"{self.base_url}/course/view.php?id=101&section={section_num}")

        # Find all activities in this section
        activities = []

        # Different activity types
        patterns = [
            (r'href="([^"]*mod/resource/view\.php\?id=(\d+))"', 'resource'),
            (r'href="([^"]*mod/folder/view\.php\?id=(\d+))"', 'folder'),
            (r'href="([^"]*mod/page/view\.php\?id=(\d+))"', 'page'),
            (r'href="([^"]*mod/scorm/view\.php\?id=(\d+))"', 'scorm'),
            (r'href="([^"]*mod/hvp/view\.php\?id=(\d+))"', 'hvp'),
            (r'href="([^"]*mod/lesson/view\.php\?id=(\d+))"', 'lesson'),
            (r'href="([^"]*mod/quiz/view\.php\?id=(\d+))"', 'quiz'),
            (r'href="([^"]*mod/glossary/view\.php\?id=(\d+))"', 'glossary'),
        ]

        for pattern, act_type in patterns:
            for match in re.finditer(pattern, html):
                url, aid = match.groups()
                url = url.replace('&amp;', '&')
                if not url.startswith('http'):
                    url = self.base_url + url
                activities.append({'type': act_type, 'url': url, 'id': aid})

        # Get activity names
        name_map = {}
        for match in re.finditer(r'id=(\d+)"[^>]*>\s*<span[^>]*class="[^"]*instancename[^"]*"[^>]*>([^<]+)', html):
            aid, name = match.groups()
            name_map[aid] = name.strip()

        # Also try alternate pattern
        for match in re.finditer(r'mod/\w+/view\.php\?id=(\d+)"[^>]*title="([^"]+)"', html):
            aid, name = match.groups()
            if aid not in name_map:
                name_map[aid] = name.strip()

        print(f"Found {len(activities)} activities")

        for i, activity in enumerate(activities, 1):
            act_type = activity['type']
            act_url = activity['url']
            act_id = activity['id']
            act_name = name_map.get(act_id, f"{act_type}_{act_id}")

            print(f"\n  [{i}/{len(activities)}] {act_type.upper()}: {act_name}")

            if act_type == 'resource':
                # Download file resource
                res_html = self.fetch(act_url)
                files = self.extract_pluginfiles(res_html)

                # Also check for redirect
                redirect = re.search(r'content="0;url=([^"]+)"', res_html)
                if redirect:
                    files.append(redirect.group(1).replace('&amp;', '&'))

                for file_url in files:
                    if not file_url.startswith('http'):
                        file_url = self.base_url + file_url
                    result = self.download_file(file_url, save_dir, act_name)
                    if result:
                        filepath, size = result
                        print(f"    Downloaded: {os.path.basename(filepath)} ({size})")
                        self.downloaded.append(filepath)
                        section_summary.append(f"[RESOURCE] {act_name} - {os.path.basename(filepath)} ({size})")

            elif act_type == 'folder':
                # Download folder contents
                folder_dir = os.path.join(save_dir, self.sanitize(act_name))
                os.makedirs(folder_dir, exist_ok=True)

                folder_html = self.fetch(act_url)
                files = self.extract_pluginfiles(folder_html)

                for file_url in files:
                    if not file_url.startswith('http'):
                        file_url = self.base_url + file_url
                    result = self.download_file(file_url, folder_dir, None)
                    if result:
                        filepath, size = result
                        print(f"    Downloaded: {os.path.basename(filepath)} ({size})")
                        self.downloaded.append(filepath)
                        section_summary.append(f"[FOLDER] {act_name}/{os.path.basename(filepath)} ({size})")

            elif act_type == 'page':
                # Save page content
                page_html = self.fetch(act_url)

                # Download any files on the page
                files = self.extract_pluginfiles(page_html)
                for file_url in files:
                    if not file_url.startswith('http'):
                        file_url = self.base_url + file_url
                    result = self.download_file(file_url, save_dir, act_name)
                    if result:
                        filepath, size = result
                        print(f"    Downloaded: {os.path.basename(filepath)} ({size})")
                        self.downloaded.append(filepath)

                # Extract and save text content
                content = re.search(r'<div[^>]*role="main"[^>]*>(.*?)</div>\s*<', page_html, re.DOTALL)
                if content:
                    text = re.sub(r'<[^>]+>', '\n', content.group(1))
                    text = re.sub(r'\n\s*\n', '\n\n', text).strip()
                    if len(text) > 100:
                        filepath = os.path.join(save_dir, self.sanitize(act_name) + '.txt')
                        with open(filepath, 'w', encoding='utf-8') as f:
                            f.write(f"=== {act_name} ===\n\n{text}")
                        print(f"    Saved: {os.path.basename(filepath)}")
                        self.downloaded.append(filepath)
                        section_summary.append(f"[PAGE] {act_name}.txt")

            elif act_type == 'scorm':
                # SCORM packages - try to download the package
                scorm_html = self.fetch(act_url)

                # Look for SCORM package download
                package_url = re.search(r'href="([^"]*mod/scorm/[^"]*)".*?download', scorm_html, re.DOTALL)
                if not package_url:
                    # Try pluginfile
                    files = self.extract_pluginfiles(scorm_html)
                    for file_url in files:
                        if not file_url.startswith('http'):
                            file_url = self.base_url + file_url
                        result = self.download_file(file_url, save_dir, act_name)
                        if result:
                            filepath, size = result
                            print(f"    Downloaded SCORM: {os.path.basename(filepath)} ({size})")
                            self.downloaded.append(filepath)
                            section_summary.append(f"[SCORM] {act_name} ({size})")
                else:
                    print(f"    SCORM package (interactive - cannot download directly)")
                    section_summary.append(f"[SCORM] {act_name} (interactive module)")

            elif act_type == 'hvp':
                # H5P interactive content
                print(f"    H5P Interactive Content (online only)")
                section_summary.append(f"[H5P] {act_name} (interactive module)")

            elif act_type == 'quiz':
                # Save quiz info
                quiz_html = self.fetch(act_url)
                info = f"Quiz: {act_name}\nURL: {act_url}\n"

                # Get attempts/grades if available
                grades = re.findall(r'Grade[^:]*:\s*([^<\n]+)', quiz_html)
                if grades:
                    info += f"Your grade: {grades[0].strip()}\n"

                filepath = os.path.join(save_dir, self.sanitize(act_name) + '_quiz_info.txt')
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(info)
                print(f"    Saved quiz info")
                self.downloaded.append(filepath)
                section_summary.append(f"[QUIZ] {act_name}")

            elif act_type == 'lesson':
                # Lesson activity
                print(f"    Lesson (interactive - must be done online)")
                section_summary.append(f"[LESSON] {act_name} (interactive)")

            elif act_type == 'glossary':
                # Download glossary terms
                gloss_html = self.fetch(act_url)
                terms = re.findall(r'<dt[^>]*>([^<]+)</dt>\s*<dd[^>]*>([^<]+)</dd>', gloss_html, re.DOTALL)
                if terms:
                    filepath = os.path.join(save_dir, self.sanitize(act_name) + '.txt')
                    with open(filepath, 'w', encoding='utf-8') as f:
                        f.write(f"=== {act_name} ===\n\n")
                        for term, definition in terms:
                            f.write(f"{term.strip()}\n{'-'*20}\n{definition.strip()}\n\n")
                    print(f"    Saved glossary")
                    self.downloaded.append(filepath)
                    section_summary.append(f"[GLOSSARY] {act_name}")

        return section_summary

    def download_course(self):
        """Download entire JCF course by clusters"""
        course_dir = os.path.join(self.download_dir, "JCF_Driving_Course")

        sections = [
            (0, "General"),
            (1, "Cluster_1"),
            (2, "Cluster_2"),
            (3, "Cluster_3"),
            (4, "Cluster_4"),
            (5, "Cluster_5"),
            (6, "Cluster_6"),
            (7, "OTHER_CONTENT"),
            (8, "Course_Evaluation")
        ]

        all_summaries = []

        for section_num, section_name in sections:
            section_dir = os.path.join(course_dir, section_name)
            summary = self.download_section(section_num, section_name, section_dir)
            all_summaries.append((section_name, summary))

        # Create summary file
        summary_file = os.path.join(course_dir, "DOWNLOAD_SUMMARY.txt")
        with open(summary_file, 'w', encoding='utf-8') as f:
            f.write("=" * 60 + "\n")
            f.write("JCF DRIVING COURSE - DOWNLOAD SUMMARY\n")
            f.write(f"Downloaded: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
            f.write("=" * 60 + "\n\n")

            for section_name, items in all_summaries:
                f.write(f"\n{section_name}\n")
                f.write("-" * 40 + "\n")
                for item in items:
                    f.write(f"  {item}\n")

            f.write(f"\n\nTotal files downloaded: {len(self.downloaded)}\n")

        return course_dir


def main():
    MOODLE_URL = "https://ecampus.npcj.edu.jm"
    USERNAME = "dwayne.aitken"
    PASSWORD = "D@a42214221"
    DOWNLOAD_DIR = os.path.expanduser("~/moodle-reader/downloads")

    print("=" * 60)
    print("JCF DRIVING COURSE DOWNLOADER")
    print("Downloading content organized by Clusters")
    print("=" * 60)

    downloader = JCFDownloader(MOODLE_URL, USERNAME, PASSWORD, DOWNLOAD_DIR)

    if not downloader.login():
        print("Login failed!")
        return

    course_dir = downloader.download_course()

    print("\n" + "=" * 60)
    print("DOWNLOAD COMPLETE!")
    print("=" * 60)
    print(f"Total files: {len(downloader.downloaded)}")
    print(f"Location: {course_dir}")
    print("\nFolder structure:")
    print("  JCF_Driving_Course/")
    print("    ├── General/")
    print("    ├── Cluster_1/")
    print("    ├── Cluster_2/")
    print("    ├── Cluster_3/")
    print("    ├── Cluster_4/")
    print("    ├── Cluster_5/")
    print("    ├── Cluster_6/")
    print("    ├── OTHER_CONTENT/")
    print("    └── Course_Evaluation/")


if __name__ == "__main__":
    main()
