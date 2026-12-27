
#!/usr/bin/env python3

import sys
from html.parser import HTMLParser
from urllib.parse import urljoin, urlparse
from urllib.request import Request, urlopen
from urllib.error import HTTPError, URLError

class LinkParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.links = []

    def handle_starttag(self, tag, attrs):
        if tag == "a":
            href = dict(attrs).get("href")
            if href:
                self.links.append(href)

def main():
    if len(sys.argv) != 2:
        print("Usage: python scripts/check-links.py https://example.com")
        sys.exit(2)

    base_url = sys.argv[1]

    if urlparse(base_url).scheme != "https":
        print("Please provide an HTTPS URL")
        sys.exit(2)

    try:
        request = Request(
            base_url,
            headers={"User-Agent": "WebsiteLaunchAuditor/1.0"}
        )
        with urlopen(request, timeout=15) as response:
            html = response.read().decode("utf-8", errors="replace")
    except Exception as error:
        print(f"Unable to load website: {error}")
        sys.exit(1)

    parser = LinkParser()
    parser.feed(html)

    failures = 0
    checked = set()

    for href in parser.links:
        target = urljoin(base_url, href)
        parsed = urlparse(target)

        if parsed.scheme not in ("http", "https"):
            continue

        if target in checked:
            continue

        checked.add(target)

        try:
            request = Request(
                target,
                method="HEAD",
                headers={"User-Agent": "WebsiteLaunchAuditor/1.0"}
            )
            with urlopen(request, timeout=10) as response:
                print(f"PASS {response.status} {target}")
        except HTTPError as error:
            if error.code in (405, 501):
                print(f"SKIP HEAD unsupported: {target}")
            else:
                print(f"FAIL {error.code} {target}")
                failures += 1
        except (URLError, TimeoutError) as error:
            print(f"FAIL {target}: {error}")
            failures += 1

    print(f"\nChecked: {len(checked)} links")
    print(f"Failures: {failures}")

    sys.exit(1 if failures else 0)

if __name__ == "__main__":
    main()
