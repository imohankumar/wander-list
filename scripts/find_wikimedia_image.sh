#!/usr/bin/env bash
# find_wikimedia_image.sh
#
# Usage:
#   bash find_wikimedia_image.sh "Hanle Monastery"          # top 5 results
#   bash find_wikimedia_image.sh "Hanle Monastery" 10        # top 10 results
#   bash find_wikimedia_image.sh "Hanle Monastery" 5 verify  # also HEAD-check each URL
#
# Searches Wikimedia Commons for files matching the query, then resolves
# each result to its canonical upload.wikimedia.org URL. Output is one
# result per line:
#   <dim>  <url>  <title>
#
# These URLs can be dropped straight into HTML <img src> or
# `background-image: url(...)`. They are NOT hallucinated — every one
# is fetched from the live Commons API.

set -euo pipefail

QUERY="${1:?Usage: $0 <query> [limit] [verify]}"
LIMIT="${2:-5}"
VERIFY="${3:-}"

UA="Mozilla/5.0 (compatible; wander-list-skill/1.0)"

# Step 1: search the File namespace
SEARCH_URL="https://commons.wikimedia.org/w/api.php?action=query&list=search&srsearch=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$QUERY")&srnamespace=6&srlimit=$LIMIT&format=json"

TITLES=$(curl -s -A "$UA" "$SEARCH_URL" | python3 -c "
import sys, json
d = json.load(sys.stdin)
for x in d.get('query', {}).get('search', []):
    print(x['title'])
")

if [ -z "$TITLES" ]; then
  echo "No results for: $QUERY" >&2
  exit 1
fi

# Step 2: for each title, resolve canonical URL + size
while IFS= read -r TITLE; do
  ENC=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$TITLE")
  INFO_URL="https://commons.wikimedia.org/w/api.php?action=query&titles=$ENC&prop=imageinfo&iiprop=url|size&format=json"

  RESULT=$(curl -s -A "$UA" "$INFO_URL" | python3 -c "
import sys, json
d = json.load(sys.stdin)
pages = d.get('query',{}).get('pages',{})
for p in pages.values():
    if 'imageinfo' in p:
        ii = p['imageinfo'][0]
        url = ii['url'].split('?')[0]
        w = ii.get('width','?')
        h = ii.get('height','?')
        print(f'{w}x{h}\t{url}')
    else:
        print('NOT_FOUND\tNONE')
")

  # Optionally verify with a HEAD request
  if [ "$VERIFY" = "verify" ]; then
    URL=$(echo "$RESULT" | awk -F'\t' '{print $2}')
    if [ "$URL" != "NONE" ]; then
      STATUS=$(curl -s -o /dev/null -w "%{http_code}" -A "$UA" "$URL" || echo "ERR")
      echo "$RESULT	[$STATUS]	$TITLE"
    else
      echo "$RESULT	[-]	$TITLE"
    fi
  else
    echo "$RESULT	$TITLE"
  fi
done <<< "$TITLES"
