#!/bin/sh
# Copy the latest pages and logo files from the project's brand folder into this repo,
# then add the "Coming soon / Logo system" tab switcher to both pages.
# Usage: ./sync.sh [/path/to/brand]
set -e
B=${1:-/mnt/project-files/brand}
cd "$(dirname "$0")"
cp "$B/bustd-coming-soon.html" index.html
cp "$B/bustd-logo-system.html" logo/index.html
cp "$B"/logo/*.svg assets/ && cp "$B"/logo/png/*.png assets/
python3 - index.html logo/index.html <<'PY'
import sys, re
tabs = open('partials/site-tabs.html').read()
for f in sys.argv[1:]:
    s = open(f).read()
    s = re.sub(r'<!-- site-tabs:.*?<!-- /site-tabs -->\n?', '', s, flags=re.S)
    # Artifact sources are fragments: give them a real document head for the live site.
    if not s.lstrip().lower().startswith('<!doctype'):
        head = '<!doctype html>\n<html lang="en">\n'
        if 'charset' not in s[:2000].lower():
            head += '<meta charset="utf-8">\n'
        if 'name="viewport"' not in s:
            head += '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n'
        if 'rel="icon"' not in s:
            head += '<link rel="icon" href="/assets/bustd-mark.svg" type="image/svg+xml">\n'
        s = head + s
    # Skip the switcher on a page that already links to the logo system in its own nav.
    if not (f == 'index.html' and 'href="/logo"' in s):
        i = s.rfind('</body>')
        s = s[:i] + tabs + s[i:] if i != -1 else s + tabs
    open(f, 'w').write(s)
PY
echo "Synced. Commit and push to publish."
