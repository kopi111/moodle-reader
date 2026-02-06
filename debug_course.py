#!/usr/bin/env python3
"""Debug JCF course structure"""

import urllib.request
import urllib.parse
import http.cookiejar
import re
import ssl

ssl._create_default_https_context = ssl._create_unverified_context

MOODLE_URL = "https://ecampus.npcj.edu.jm"
USERNAME = "dwayne.aitken"
PASSWORD = "D@a42214221"

cookie_jar = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cookie_jar))
opener.addheaders = [('User-Agent', 'Mozilla/5.0')]

def fetch(url, data=None):
    try:
        if data:
            data = urllib.parse.urlencode(data).encode('utf-8')
        request = urllib.request.Request(url, data)
        response = opener.open(request, timeout=30)
        return response.read().decode('utf-8', errors='ignore')
    except Exception as e:
        return ""

# Login
print("Logging in...")
html = fetch(f"{MOODLE_URL}/login/index.php")
token_match = re.search(r'name="logintoken"\s+value="([^"]+)"', html)
login_token = token_match.group(1) if token_match else ''
html = fetch(f"{MOODLE_URL}/login/index.php", {
    'username': USERNAME, 'password': PASSWORD, 'logintoken': login_token
})
print("Logged in!")

# Get JCF course
print("\nFetching JCF course (ID 101)...")
html = fetch(f"{MOODLE_URL}/course/view.php?id=101")

# Save HTML for analysis
with open('jcf_course.html', 'w') as f:
    f.write(html)
print("Saved to jcf_course.html")

# Look for all links
print("\n--- All mod links found ---")
mod_links = re.findall(r'href="([^"]*mod/[^"]+)"', html)
for link in set(mod_links):
    print(f"  {link}")

print("\n--- Activity names ---")
# Look for activity instances
instance_names = re.findall(r'class="[^"]*instancename[^"]*"[^>]*>([^<]+)', html)
for name in instance_names:
    print(f"  {name.strip()}")

print("\n--- Looking for content in sections ---")
# Check each section URL
for i in range(10):
    section_url = f"{MOODLE_URL}/course/view.php?id=101&section={i}"
    section_html = fetch(section_url)

    # Count activities in this section
    activities = re.findall(r'href="[^"]*mod/(\w+)/view\.php', section_html)
    if activities:
        print(f"\nSection {i}: {len(activities)} activities")
        for act in set(activities):
            count = activities.count(act)
            print(f"  - {act}: {count}")
