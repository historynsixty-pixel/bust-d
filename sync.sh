#!/bin/sh
# Copy the latest pages and logo files from the project's brand folder into this repo.
# Usage: ./sync.sh /path/to/brand
B=${1:-/mnt/project-files/brand}
cp "$B/bustd-coming-soon.html" index.html
cp "$B/bustd-logo-system.html" logo/index.html
cp "$B"/logo/*.svg assets/ && cp "$B"/logo/png/*.png assets/
echo "Synced. Commit and push to publish."
