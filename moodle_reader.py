#!/usr/bin/env python3
"""
Moodle eCampus Reader
Logs into Moodle and extracts course content to a text file
Uses Moodle Web Services API
"""

import urllib.request
import urllib.parse
import http.cookiejar
import re
import json
from html.parser import HTMLParser
from datetime import datetime
import os
import ssl

# Disable SSL verification for compatibility
ssl._create_default_https_context = ssl._create_unverified_context


class MoodleReader:
    def __init__(self, base_url, username, password):
        self.base_url = base_url.rstrip('/')
        self.username = username
        self.password = password
        self.sesskey = None
        self.userid = None

        # Setup session
        self.cookie_jar = http.cookiejar.CookieJar()
        self.opener = urllib.request.build_opener(
            urllib.request.HTTPCookieProcessor(self.cookie_jar)
        )
        self.opener.addheaders = [
            ('User-Agent', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36')
        ]

    def fetch(self, url, data=None, json_data=None):
        """Fetch a URL and return content"""
        try:
            headers = {}
            if json_data:
                data = json.dumps(json_data).encode('utf-8')
                headers['Content-Type'] = 'application/json'
            elif data:
                data = urllib.parse.urlencode(data).encode('utf-8')

            request = urllib.request.Request(url, data, headers)
            response = self.opener.open(request, timeout=30)
            return response.read().decode('utf-8', errors='ignore')
        except Exception as e:
            print(f"Error fetching {url}: {e}")
            return ""

    def login(self):
        """Login to Moodle"""
        print(f"Attempting to login to {self.base_url}...")

        # Get login page
        login_url = f"{self.base_url}/login/index.php"
        html = self.fetch(login_url)

        if not html:
            print("Failed to access login page")
            return False

        # Extract login token
        token_match = re.search(r'name="logintoken"\s+value="([^"]+)"', html)
        login_token = token_match.group(1) if token_match else ''

        # Login
        login_data = {
            'username': self.username,
            'password': self.password,
            'logintoken': login_token,
            'anchor': ''
        }
        html = self.fetch(login_url, login_data)

        # Extract sesskey and userid
        sesskey_match = re.search(r'"sesskey":"([^"]+)"', html)
        if sesskey_match:
            self.sesskey = sesskey_match.group(1)

        userid_match = re.search(r'data-userid="(\d+)"', html)
        if userid_match:
            self.userid = userid_match.group(1)

        if 'logout' in html.lower() or self.sesskey:
            print(f"Login successful! User ID: {self.userid}")
            return True
        else:
            print("Login failed")
            return False

    def call_ajax(self, method, args):
        """Call Moodle AJAX API"""
        url = f"{self.base_url}/lib/ajax/service.php?sesskey={self.sesskey}&info={method}"

        payload = [{
            "index": 0,
            "methodname": method,
            "args": args
        }]

        result = self.fetch(url, json_data=payload)
        try:
            data = json.loads(result)
            if data and len(data) > 0:
                if 'data' in data[0]:
                    return data[0]['data']
                elif 'error' not in data[0]:
                    return data[0]
        except json.JSONDecodeError:
            pass
        return None

    def get_courses(self):
        """Get user's enrolled courses using AJAX API"""
        print("\nFetching your courses...")

        # Try the core_course_get_enrolled_courses_by_timeline_classification method
        result = self.call_ajax("core_course_get_enrolled_courses_by_timeline_classification", {
            "offset": 0,
            "limit": 0,
            "classification": "all",
            "sort": "fullname",
            "customfieldname": "",
            "customfieldvalue": ""
        })

        courses = []
        if result and 'courses' in result:
            for course in result['courses']:
                courses.append({
                    'id': course.get('id'),
                    'name': course.get('fullname', course.get('shortname', 'Unknown')),
                    'shortname': course.get('shortname', ''),
                    'url': f"{self.base_url}/course/view.php?id={course.get('id')}"
                })

        # If no courses from API, try scraping my/courses.php
        if not courses:
            print("Trying alternative method...")
            html = self.fetch(f"{self.base_url}/my/courses.php")

            # Look for course cards
            pattern = r'data-course-id="(\d+)"[^>]*>.*?class="[^"]*coursename[^"]*"[^>]*>([^<]+)'
            for match in re.finditer(pattern, html, re.DOTALL):
                course_id, name = match.groups()
                courses.append({
                    'id': course_id,
                    'name': name.strip(),
                    'url': f"{self.base_url}/course/view.php?id={course_id}"
                })

        print(f"Found {len(courses)} courses")
        for c in courses:
            print(f"  - {c['name']}")
        return courses

    def get_course_content(self, course_id):
        """Get content from a course"""
        print(f"  Fetching course {course_id}...")

        url = f"{self.base_url}/course/view.php?id={course_id}"
        html = self.fetch(url)

        content = {
            'id': course_id,
            'title': '',
            'sections': [],
            'activities': []
        }

        # Get title
        title_match = re.search(r'<h1[^>]*>([^<]+)</h1>', html)
        if title_match:
            content['title'] = title_match.group(1).strip()

        # Get sections
        section_pattern = r'aria-label="([^"]*Section[^"]*)"'
        for match in re.finditer(section_pattern, html, re.IGNORECASE):
            section = match.group(1).strip()
            if section and section not in content['sections']:
                content['sections'].append(section)

        # More section patterns
        section_pattern2 = r'class="[^"]*sectionname[^"]*"[^>]*>([^<]+)'
        for match in re.finditer(section_pattern2, html, re.IGNORECASE):
            section = match.group(1).strip()
            if section and section not in content['sections']:
                content['sections'].append(section)

        # Get activities
        activity_patterns = [
            (r'href="([^"]*mod/assign/view\.php\?id=(\d+))"[^>]*>.*?instancename[^>]*>([^<]*)', 'assignment'),
            (r'href="([^"]*mod/quiz/view\.php\?id=(\d+))"[^>]*>.*?instancename[^>]*>([^<]*)', 'quiz'),
            (r'href="([^"]*mod/forum/view\.php\?id=(\d+))"[^>]*>.*?instancename[^>]*>([^<]*)', 'forum'),
            (r'href="([^"]*mod/resource/view\.php\?id=(\d+))"[^>]*>.*?instancename[^>]*>([^<]*)', 'resource'),
            (r'href="([^"]*mod/page/view\.php\?id=(\d+))"[^>]*>.*?instancename[^>]*>([^<]*)', 'page'),
            (r'href="([^"]*mod/url/view\.php\?id=(\d+))"[^>]*>.*?instancename[^>]*>([^<]*)', 'link'),
            (r'href="([^"]*mod/folder/view\.php\?id=(\d+))"[^>]*>.*?instancename[^>]*>([^<]*)', 'folder'),
        ]

        seen_ids = set()
        for pattern, activity_type in activity_patterns:
            for match in re.finditer(pattern, html, re.IGNORECASE | re.DOTALL):
                url, act_id, name = match.groups()
                if act_id not in seen_ids and name.strip():
                    seen_ids.add(act_id)
                    full_url = url if url.startswith('http') else self.base_url + url
                    content['activities'].append({
                        'id': act_id,
                        'name': name.strip()[:100],
                        'type': activity_type,
                        'url': full_url
                    })

        # Simpler pattern for activities
        simple_patterns = [
            (r'mod/assign/view\.php\?id=(\d+)"[^>]*title="([^"]+)"', 'assignment'),
            (r'mod/quiz/view\.php\?id=(\d+)"[^>]*title="([^"]+)"', 'quiz'),
            (r'mod/resource/view\.php\?id=(\d+)"[^>]*title="([^"]+)"', 'resource'),
            (r'mod/page/view\.php\?id=(\d+)"[^>]*title="([^"]+)"', 'page'),
            (r'mod/forum/view\.php\?id=(\d+)"[^>]*title="([^"]+)"', 'forum'),
        ]

        for pattern, activity_type in simple_patterns:
            for match in re.finditer(pattern, html, re.IGNORECASE):
                act_id, name = match.groups()
                if act_id not in seen_ids and name.strip():
                    seen_ids.add(act_id)
                    content['activities'].append({
                        'id': act_id,
                        'name': name.strip()[:100],
                        'type': activity_type,
                        'url': f"{self.base_url}/mod/{activity_type}/view.php?id={act_id}"
                    })

        return content

    def get_quiz_attempts(self, quiz_id):
        """Get quiz attempt details"""
        url = f"{self.base_url}/mod/quiz/view.php?id={quiz_id}"
        html = self.fetch(url)

        attempts = []
        # Look for attempt summary
        grade_match = re.search(r'Grade[^:]*:\s*([^<]+)', html)
        if grade_match:
            attempts.append({'grade': grade_match.group(1).strip()})

        return attempts

    def get_grades(self):
        """Get user grades"""
        print("\nFetching grades...")
        grades = []

        # Try grade overview
        html = self.fetch(f"{self.base_url}/grade/report/overview/index.php")

        # Look for grade table
        row_pattern = r'<tr[^>]*>.*?href="[^"]*course/view\.php\?id=(\d+)"[^>]*>([^<]+)</a>.*?<td[^>]*>([^<]*)</td>'
        for match in re.finditer(row_pattern, html, re.DOTALL):
            course_id, course_name, grade = match.groups()
            grades.append({
                'course_id': course_id,
                'course': course_name.strip(),
                'grade': grade.strip() if grade.strip() else 'N/A'
            })

        return grades

    def get_quiz_results_for_course(self, course_id):
        """Get quiz results for a specific course"""
        results = []

        # Get quiz list for course
        url = f"{self.base_url}/mod/quiz/index.php?id={course_id}"
        html = self.fetch(url)

        # Find quizzes and their grades
        quiz_pattern = r'href="([^"]*mod/quiz/view\.php\?id=(\d+))"[^>]*>([^<]+)</a>.*?<td[^>]*>([^<]*)</td>.*?<td[^>]*>([^<]*)</td>'
        for match in re.finditer(quiz_pattern, html, re.DOTALL):
            url, quiz_id, name, _, grade = match.groups()
            results.append({
                'id': quiz_id,
                'name': name.strip(),
                'grade': grade.strip() if grade.strip() else 'Not attempted'
            })

        return results

    def save_to_file(self, data, filename='moodle_data.txt'):
        """Save data to text file"""
        filepath = os.path.join(os.path.dirname(os.path.abspath(__file__)), filename)

        with open(filepath, 'w', encoding='utf-8') as f:
            f.write("=" * 60 + "\n")
            f.write("MOODLE ECAMPUS DATA EXPORT\n")
            f.write(f"Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
            f.write(f"User: {self.username}\n")
            f.write(f"User ID: {self.userid}\n")
            f.write(f"Site: {self.base_url}\n")
            f.write("=" * 60 + "\n\n")

            # Courses
            if data.get('courses'):
                f.write("ENROLLED COURSES\n")
                f.write("-" * 40 + "\n")
                for i, course in enumerate(data['courses'], 1):
                    f.write(f"{i}. {course['name']}\n")
                    if course.get('shortname'):
                        f.write(f"   Short name: {course['shortname']}\n")
                    f.write(f"   ID: {course['id']}\n")
                    f.write(f"   URL: {course['url']}\n\n")

            # Course Content
            if data.get('content'):
                f.write("\nCOURSE CONTENT DETAILS\n")
                f.write("-" * 40 + "\n")
                for course_content in data['content']:
                    title = course_content.get('title') or f"Course {course_content.get('id', '?')}"
                    f.write(f"\n{'='*50}\n")
                    f.write(f"COURSE: {title}\n")
                    f.write(f"{'='*50}\n")

                    if course_content.get('sections'):
                        f.write("\nSections:\n")
                        for section in course_content['sections']:
                            f.write(f"  - {section}\n")

                    if course_content.get('activities'):
                        f.write("\nActivities:\n")
                        for activity in course_content['activities']:
                            f.write(f"  [{activity['type'].upper():12}] {activity['name']}\n")
                            f.write(f"                    URL: {activity['url']}\n")

                    if course_content.get('quizzes'):
                        f.write("\nQuiz Results:\n")
                        for quiz in course_content['quizzes']:
                            f.write(f"  - {quiz['name']}: {quiz.get('grade', 'N/A')}\n")

            # Grades Overview
            if data.get('grades'):
                f.write("\n\nGRADES OVERVIEW\n")
                f.write("-" * 40 + "\n")
                for grade in data['grades']:
                    f.write(f"  {grade['course']}: {grade['grade']}\n")

            f.write("\n" + "=" * 60 + "\n")
            f.write("END OF REPORT\n")
            f.write("=" * 60 + "\n")

        print(f"\nData saved to: {filepath}")
        return filepath


def main():
    # Configuration
    MOODLE_URL = "https://ecampus.npcj.edu.jm"
    USERNAME = "dwayne.aitken"
    PASSWORD = "D@a42214221"

    print("=" * 50)
    print("MOODLE ECAMPUS READER")
    print("=" * 50)

    # Create reader
    reader = MoodleReader(MOODLE_URL, USERNAME, PASSWORD)

    # Login
    if not reader.login():
        print("\nFailed to login. Please check credentials.")
        return

    # Collect data
    data = {}

    # Get courses
    data['courses'] = reader.get_courses()

    # Get content from each course
    data['content'] = []
    for course in data['courses']:
        content = reader.get_course_content(course['id'])
        # Also get quiz results for this course
        content['quizzes'] = reader.get_quiz_results_for_course(course['id'])
        data['content'].append(content)

    # Get grades
    data['grades'] = reader.get_grades()

    # Save to file
    output_file = reader.save_to_file(data, 'moodle_data.txt')

    print("\n" + "=" * 50)
    print("COMPLETE!")
    print(f"Output saved to: {output_file}")
    print("=" * 50)


if __name__ == "__main__":
    main()
