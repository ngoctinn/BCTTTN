import urllib.request
import json
import time

def search_repos(queries):
    repos = set()
    for query in queries:
        url = f"https://api.github.com/search/repositories?q={urllib.parse.quote(query)}"
        req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
        try:
            with urllib.request.urlopen(req) as response:
                data = json.loads(response.read().decode())
                for item in data.get('items', []):
                    repos.add(item['html_url'])
        except Exception as e:
            pass
        time.sleep(2)
    for r in repos:
        print(r)

search_repos(["fcj hugo", "aws fcj report", "fcj internship", "aws study group hugo", "fcj-internship-report", "aws-fcj-github-page-template"])
