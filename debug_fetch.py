#!/usr/bin/env python3
"""Debug script to see actual Moodle HTML structure"""

import urllib.request
import urllib.parse
import http.cookiejar
import re
from html.parser import HTMLParser
import ssl

ssl._create_default_https_context = ssl._create_unverified_context

MOODLE_URL = "https://ecampus.npcj.edu.jm"
USERNAME = "dwayne.aitken"
PASSWORD = "D@a42214221"

# Setup session
cookie_jar = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cookie_jar))
opener.addheaders = [('User-Agent', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36')]

def fetch(url, data=None):
    try:
        if data:
            data = urllib.parse.urlencode(data).encode('utf-8')
        request = urllib.request.Request(url, data)
        response = opener.open(request, timeout=30)
        return response.read().decode('utf-8', errors='ignore')
    except Exception as e:
        print(f"Error: {e}")
        return ""

# Login
print("Logging in...")
html = fetch(f"{MOODLE_URL}/login/index.php")
token_match = re.search(r'name="logintoken"\s+value="([^"]+)"', html)
login_token = token_match.group(1) if token_match else ''

login_data = {
    'username': USERNAME,
    'password': PASSWORD,
    'logintoken': login_token,
    'anchor': ''
}
html = fetch(f"{MOODLE_URL}/login/index.php", login_data)

if 'logout' in html.lower() or 'sesskey' in html:
    print("Login successful!")
else:
    print("Login may have failed")

# Fetch dashboard
print("\nFetching dashboard...")
dashboard_html = fetch(f"{MOODLE_URL}/my/")

# Save to file for analysis
with open('dashboard.html', 'w') as f:
    f.write(dashboard_html)
print("Saved dashboard to dashboard.html")

# Try to find course related content
print("\n--- Looking for courses ---")
course_patterns = [
    r'course/view\.php\?id=(\d+)',
    r'courseid["\']?\s*[:=]\s*["\']?(\d+)',
    r'data-courseid="(\d+)"',
    r'"courseid":(\d+)',
]

for pattern in course_patterns:
    matches = re.findall(pattern, dashboard_html)
    if matches:
        print(f"Pattern '{pattern}': Found IDs: {set(matches)}")

# Look for course names
print("\n--- Course-related text ---")
course_text = re.findall(r'class="[^"]*course[^"]*"[^>]*>([^<]{3,100})', dashboard_html, re.IGNORECASE)
for text in course_text[:10]:
    print(f"  - {text.strip()}")

# Check what pages are available
print("\n--- Trying alternative pages ---")
pages_to_try = [
    '/my/courses.php',
    '/course/index.php',
    '/user/profile.php',
]

for page in pages_to_try:
    html = fetch(f"{MOODLE_URL}{page}")
    course_ids = re.findall(r'course/view\.php\?id=(\d+)', html)
    print(f"{page}: Found {len(set(course_ids))} unique course IDs")
