#!/usr/bin/env python3
"""
Enhanced Moodle Downloader - Downloads SCORM and H5P content
"""

import urllib.request
import urllib.parse
import http.cookiejar
import re
import os
import ssl
import json
import zipfile
import io
from datetime import datetime

ssl._create_default_https_context = ssl._create_unverified_context


class SCORMDownloader:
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

        self.sesskey = None
        self.downloaded = []

    def fetch(self, url, data=None):
        try:
            if data:
                data = urllib.parse.urlencode(data).encode('utf-8')
            request = urllib.request.Request(url, data)
            response = self.opener.open(request, timeout=120)
            return response.read().decode('utf-8', errors='ignore')
        except Exception as e:
            print(f"    Error fetching {url}: {e}")
            return ""

    def fetch_binary(self, url):
        try:
            request = urllib.request.Request(url)
            response = self.opener.open(request, timeout=180)
            return response.read(), response.headers
        except Exception as e:
            print(f"    Error: {e}")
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
            # Get sesskey for API calls
            sesskey_match = re.search(r'"sesskey":"([^"]+)"', html)
            if sesskey_match:
                self.sesskey = sesskey_match.group(1)
            else:
                sesskey_match = re.search(r'sesskey=([a-zA-Z0-9]+)', html)
                if sesskey_match:
                    self.sesskey = sesskey_match.group(1)
            return True
        return False

    def sanitize(self, name):
        name = re.sub(r'[<>:"/\\|?*]', '_', name)
        return name.strip()[:100]

    def download_scorm_package(self, scorm_url, scorm_id, name, save_dir):
        """Try multiple methods to download SCORM content"""
        print(f"\n  Attempting SCORM download: {name}")

        # Method 1: Try to access SCORM player and get content URLs
        scorm_html = self.fetch(scorm_url)

        # Look for the SCORM player launch URL
        launch_match = re.search(r'mod/scorm/player\.php\?[^"\']+', scorm_html)
        if launch_match:
            player_url = self.base_url + '/' + launch_match.group(0).replace('&amp;', '&')
            print(f"    Found player URL: {player_url}")
            player_html = self.fetch(player_url)

            # Extract iframe/content sources
            content_urls = re.findall(r'src=["\']([^"\']*(?:imsmanifest|\.html|\.htm|content)[^"\']*)["\']', player_html, re.I)
            for url in content_urls:
                print(f"    Found content URL: {url}")

        # Method 2: Look for pluginfile.php links to SCORM package
        package_urls = re.findall(r'href=["\']([^"\']*pluginfile\.php[^"\']*(?:\.zip|scorm)[^"\']*)["\']', scorm_html, re.I)
        for url in package_urls:
            url = url.replace('&amp;', '&')
            if not url.startswith('http'):
                url = self.base_url + url
            print(f"    Trying package URL: {url}")
            content, headers = self.fetch_binary(url)
            if content and len(content) > 1000:
                filename = f"{self.sanitize(name)}_scorm.zip"
                filepath = os.path.join(save_dir, filename)
                with open(filepath, 'wb') as f:
                    f.write(content)
                print(f"    Downloaded: {filename} ({len(content)/1024:.0f}KB)")
                self.downloaded.append(filepath)
                return True

        # Method 3: Try mod/scorm/contentfile.php
        content_url = f"{self.base_url}/mod/scorm/contenfile.php/{scorm_id}/"
        content, headers = self.fetch_binary(content_url)
        if content and len(content) > 1000:
            filename = f"{self.sanitize(name)}_content.zip"
            filepath = os.path.join(save_dir, filename)
            with open(filepath, 'wb') as f:
                f.write(content)
            print(f"    Downloaded: {filename}")
            self.downloaded.append(filepath)
            return True

        # Method 4: Try to scrape the actual SCORM content pages
        # Look for scoframe or content iframe
        iframe_match = re.search(r'id=["\']scoframe["\'][^>]*src=["\']([^"\']+)["\']', scorm_html)
        if not iframe_match:
            iframe_match = re.search(r'<iframe[^>]*src=["\']([^"\']*content[^"\']*)["\']', scorm_html)

        if iframe_match:
            content_url = iframe_match.group(1).replace('&amp;', '&')
            if not content_url.startswith('http'):
                content_url = self.base_url + content_url
            print(f"    Found content iframe: {content_url}")

            # Create folder for this SCORM
            scorm_dir = os.path.join(save_dir, self.sanitize(name))
            os.makedirs(scorm_dir, exist_ok=True)

            # Download the main content page
            content_html = self.fetch(content_url)
            if content_html:
                filepath = os.path.join(scorm_dir, "index.html")
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(content_html)
                print(f"    Saved main content page")

                # Extract and download linked resources (images, scripts, styles)
                resources = re.findall(r'(?:src|href)=["\']([^"\']+)["\']', content_html)
                for res in resources:
                    if any(ext in res.lower() for ext in ['.jpg', '.png', '.gif', '.css', '.js', '.pdf']):
                        if not res.startswith('http'):
                            res_url = urllib.parse.urljoin(content_url, res)
                        else:
                            res_url = res
                        res_content, _ = self.fetch_binary(res_url)
                        if res_content:
                            res_name = os.path.basename(urllib.parse.urlparse(res).path)
                            res_path = os.path.join(scorm_dir, res_name)
                            with open(res_path, 'wb') as f:
                                f.write(res_content)

                self.downloaded.append(scorm_dir)
                return True

        # Method 5: Try to access via webservice/AJAX
        if self.sesskey:
            # Try SCORM API
            api_url = f"{self.base_url}/lib/ajax/service.php?sesskey={self.sesskey}"
            api_data = json.dumps([{
                "index": 0,
                "methodname": "mod_scorm_get_scorm_by_instance_id",
                "args": {"scormid": scorm_id}
            }])
            try:
                request = urllib.request.Request(
                    api_url,
                    data=api_data.encode('utf-8'),
                    headers={'Content-Type': 'application/json'}
                )
                response = self.opener.open(request, timeout=30)
                result = json.loads(response.read().decode('utf-8'))
                print(f"    API result: {result}")
            except:
                pass

        print(f"    Could not download SCORM package directly")

        # Save what we found about the SCORM
        info_file = os.path.join(save_dir, f"{self.sanitize(name)}_scorm_info.txt")
        with open(info_file, 'w', encoding='utf-8') as f:
            f.write(f"SCORM Module: {name}\n")
            f.write(f"URL: {scorm_url}\n")
            f.write(f"ID: {scorm_id}\n")
            f.write(f"\nThis is an interactive SCORM module.\n")
            f.write(f"To view the content, login to Moodle and access it directly.\n")

        return False

    def download_h5p_content(self, h5p_url, h5p_id, name, save_dir):
        """Try to download H5P content"""
        print(f"\n  Attempting H5P download: {name}")

        h5p_html = self.fetch(h5p_url)

        # Method 1: Look for export/download link
        export_match = re.search(r'href=["\']([^"\']*export[^"\']*\.h5p[^"\']*)["\']', h5p_html, re.I)
        if export_match:
            export_url = export_match.group(1).replace('&amp;', '&')
            if not export_url.startswith('http'):
                export_url = self.base_url + export_url
            print(f"    Found export URL: {export_url}")
            content, headers = self.fetch_binary(export_url)
            if content and len(content) > 1000:
                filename = f"{self.sanitize(name)}.h5p"
                filepath = os.path.join(save_dir, filename)
                with open(filepath, 'wb') as f:
                    f.write(content)
                print(f"    Downloaded: {filename} ({len(content)/1024:.0f}KB)")
                self.downloaded.append(filepath)
                return True

        # Method 2: Try mod/hvp/export.php
        export_url = f"{self.base_url}/mod/hvp/export.php?id={h5p_id}"
        content, headers = self.fetch_binary(export_url)
        if content and len(content) > 1000:
            filename = f"{self.sanitize(name)}.h5p"
            filepath = os.path.join(save_dir, filename)
            with open(filepath, 'wb') as f:
                f.write(content)
            print(f"    Downloaded: {filename} ({len(content)/1024:.0f}KB)")
            self.downloaded.append(filepath)
            return True

        # Method 3: Try to get embed content
        embed_url = f"{self.base_url}/mod/hvp/embed.php?id={h5p_id}"
        embed_html = self.fetch(embed_url)
        if embed_html and len(embed_html) > 500:
            # Save the embed HTML
            h5p_dir = os.path.join(save_dir, self.sanitize(name))
            os.makedirs(h5p_dir, exist_ok=True)

            filepath = os.path.join(h5p_dir, "embed.html")
            with open(filepath, 'w', encoding='utf-8') as f:
                f.write(embed_html)
            print(f"    Saved embed content")

            # Extract JSON content if present
            json_match = re.search(r'H5PIntegration\s*=\s*(\{.*?\});', embed_html, re.DOTALL)
            if json_match:
                try:
                    h5p_data = json.loads(json_match.group(1))
                    json_file = os.path.join(h5p_dir, "content.json")
                    with open(json_file, 'w', encoding='utf-8') as f:
                        json.dump(h5p_data, f, indent=2)
                    print(f"    Saved H5P content data")
                except:
                    pass

            self.downloaded.append(h5p_dir)
            return True

        # Method 4: Look for content in the main page
        content_match = re.search(r'class=["\']h5p-content["\'][^>]*>(.*?)</div>', h5p_html, re.DOTALL)
        if content_match:
            h5p_dir = os.path.join(save_dir, self.sanitize(name))
            os.makedirs(h5p_dir, exist_ok=True)
            filepath = os.path.join(h5p_dir, "content.html")
            with open(filepath, 'w', encoding='utf-8') as f:
                f.write(content_match.group(1))
            print(f"    Saved H5P content")
            self.downloaded.append(h5p_dir)
            return True

        print(f"    Could not download H5P content")
        return False

    def download_course(self, course_id=101):
        """Download SCORM and H5P content from course"""
        print("\n" + "=" * 60)
        print("DOWNLOADING SCORM AND H5P CONTENT")
        print("=" * 60)

        save_dir = os.path.join(self.download_dir, "SCORM_H5P_Content")
        os.makedirs(save_dir, exist_ok=True)

        # Get content from all sections (0-10)
        html = ""
        for section in range(0, 11):
            print(f"Scanning section {section}...")
            section_html = self.fetch(f"{self.base_url}/course/view.php?id={course_id}&section={section}")
            html += section_html

        # Find all SCORM modules - try multiple patterns
        scorm_modules = set()

        # Pattern 1: Standard format
        for match in re.finditer(r'href=["\']([^"\']*mod/scorm/view\.php\?id=(\d+))["\']', html):
            url, sid = match.groups()
            # Try to find name nearby
            name_match = re.search(rf'id={sid}[^>]*>.*?instancename[^>]*>([^<]+)', html, re.DOTALL)
            name = name_match.group(1).strip() if name_match else f"SCORM_{sid}"
            scorm_modules.add((url, sid, name))

        # Pattern 2: Alternate format
        for match in re.finditer(r'mod/scorm/view\.php\?id=(\d+)["\'][^>]*title=["\']([^"\']+)["\']', html):
            sid, name = match.groups()
            url = f"/mod/scorm/view.php?id={sid}"
            scorm_modules.add((url, sid, name.strip()))

        scorm_modules = list(scorm_modules)

        print(f"\nFound {len(scorm_modules)} SCORM modules")

        for url, sid, name in scorm_modules:
            url = url.replace('&amp;', '&')
            if not url.startswith('http'):
                url = self.base_url + '/' + url.lstrip('/')
            name = name.strip()
            self.download_scorm_package(url, sid, name, save_dir)

        # Find all H5P modules - try multiple patterns
        h5p_modules = set()

        # Pattern 1
        for match in re.finditer(r'href=["\']([^"\']*mod/hvp/view\.php\?id=(\d+))["\']', html):
            url, hid = match.groups()
            name_match = re.search(rf'id={hid}[^>]*>.*?instancename[^>]*>([^<]+)', html, re.DOTALL)
            name = name_match.group(1).strip() if name_match else f"H5P_{hid}"
            h5p_modules.add((url, hid, name))

        # Pattern 2
        for match in re.finditer(r'mod/hvp/view\.php\?id=(\d+)["\'][^>]*title=["\']([^"\']+)["\']', html):
            hid, name = match.groups()
            url = f"/mod/hvp/view.php?id={hid}"
            h5p_modules.add((url, hid, name.strip()))

        h5p_modules = list(h5p_modules)

        print(f"\nFound {len(h5p_modules)} H5P modules")

        for url, hid, name in h5p_modules:
            url = url.replace('&amp;', '&')
            if not url.startswith('http'):
                url = self.base_url + '/' + url.lstrip('/')
            name = name.strip()
            self.download_h5p_content(url, hid, name, save_dir)

        print(f"\n{'='*60}")
        print(f"Download complete!")
        print(f"Total items downloaded: {len(self.downloaded)}")
        print(f"Location: {save_dir}")

        return save_dir


def main():
    MOODLE_URL = "https://ecampus.npcj.edu.jm"
    USERNAME = "dwayne.aitken"
    PASSWORD = "D@a42214221"
    DOWNLOAD_DIR = os.path.expanduser("~/moodle-reader/downloads")

    downloader = SCORMDownloader(MOODLE_URL, USERNAME, PASSWORD, DOWNLOAD_DIR)

    if not downloader.login():
        print("Login failed!")
        return

    downloader.download_course(101)


if __name__ == "__main__":
    main()
