# Wikimedia Commons image sourcing

**Never hallucinate image URLs.** Wikimedia URLs follow a specific MD5-based directory pattern (`/wikipedia/commons/X/XY/Filename.jpg`) that is impossible to guess correctly. A guessed URL will 404 silently — the page builds fine but every image is broken.

Always source via the Wikimedia Commons API.

## The fast path — use the bundled helper

```bash
bash ~/.claude/skills/wander-list/scripts/find_wikimedia_image.sh "Hanle Monastery"
```

Returns the top 5 file matches with resolved canonical URLs ready to drop into HTML. For most queries this is all you need.

## Raw API endpoints

If you need finer control:

### Step 1: Search for files

```bash
curl -s -A "Mozilla/5.0 (compatible; wander-list/1.0)" \
  "https://commons.wikimedia.org/w/api.php?action=query&list=search&srsearch=QUERY&srnamespace=6&srlimit=10&format=json"
```

- `srnamespace=6` restricts to the File namespace (skip articles, PDFs ranked by relevance)
- `srlimit=10` returns up to 10 results
- Returns JSON: `{ query: { search: [{ title: "File:Name.jpg", ... }] } }`

### Step 2: Resolve canonical URL

For each file you want to use, get the actual `upload.wikimedia.org` URL:

```bash
ENC=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "File:Hanle observatory.jpg")
curl -s -A "Mozilla/5.0 (compatible; wander-list/1.0)" \
  "https://commons.wikimedia.org/w/api.php?action=query&titles=$ENC&prop=imageinfo&iiprop=url|size&format=json"
```

Returns:
```json
{
  "query": {
    "pages": {
      "12345": {
        "imageinfo": [{
          "url": "https://upload.wikimedia.org/wikipedia/commons/f/fd/Hanle_observatory.jpg",
          "width": 4666,
          "height": 3091
        }]
      }
    }
  }
}
```

Strip the `?utm_*` query params if present — they're tracking params and pollute the HTML.

## Search query patterns that work

Wikimedia search is decent but not great. These patterns yield more results:

| Goal | Bad query | Better query |
|---|---|---|
| Single named place | "Nubra" | "Nubra Valley" or "Nubra Valley Ladakh" |
| Specific landmark | "monastery Ladakh" | "Hanle Monastery" (name-first) |
| Action / activity | "trekking" | "trekking Himalaya" or "Khaliya Top hike" |
| Wildlife | "snow leopard" | "snow leopard Ladakh" |
| Cuisine | "thali" | "Himachal Pradesh cuisine" or specific dish "siddu" |
| Aerial / landscape | "aerial Manali" | "Manali landscape" or "Solang valley" |

When a query returns mostly old book scans or PDFs (`File:Travels in Kashmir... .pdf`), narrow the search:
- Add a modifier word ("photograph", "landscape", "village")
- Try a related but more specific name (the actual village name, the specific peak)
- Search via Google Image search → Wikimedia (the result page often surfaces the same file)

## Dimensions and quality

Wikimedia originals are often 4000×3000+ pixels. For a single trip page, the originals load fine on wifi but heavy on mobile data. Options:

**Use originals (default)** — the simplest path, browser caches them, and we get the highest quality on retina screens. Fine for personal-use pages.

**Thumbnails for mobile-heavy sites** — Wikimedia generates thumbnails on demand:
```
https://upload.wikimedia.org/wikipedia/commons/thumb/f/fd/Hanle_observatory.jpg/800px-Hanle_observatory.jpg
```
Just insert `/thumb` after `commons` and append `/{width}px-Filename.jpg`. Use 1200px or 1600px for desktop, 800px for mobile. **Only do this if the user has explicitly said mobile data matters** — otherwise originals are simpler.

## Curation rules per page

| Page section | Image count | What to pick |
|---|---|---|
| Hero collage | 4 | Strongest 4 — one signature shot per "moment" of the trip |
| Photo strip | 10–15 | A journey: road in → vistas → sights → people/food |
| Hidden gems grid | 6–9 | One per gem, ideally not duplicated from the photo strip |
| Stays | 0 | Skip — text-only cards |
| Food | 6–8 | One per dish; food photography is harder, accept some flatness |
| Weather | 0 | Skip — the colored cells are the visual |

**Don't repeat images across sections.** If a Hanle observatory shot is in the hero, don't use it again in the photo strip.

## Caveat: rate-limiting

If you run many API calls in a short window (e.g., resolving URLs for 30 files in a tight loop), Wikimedia rate-limits and returns 429. The helper script staggers calls slightly. For very large batches, add a `sleep 0.5` between calls.

## License

All Wikimedia Commons images are CC-licensed (most CC-BY-SA, some CC0/public domain). The page footer should always include attribution:

```html
<p style="margin-top: var(--s-sm); font-size: 12px;">
  All photos: <a href="https://commons.wikimedia.org" style="color:var(--muted);">Wikimedia Commons</a>, CC-licensed.
</p>
```

Strictly speaking, CC-BY-SA requires per-image attribution. For a personal-use page that's fine to roll up into the footer link. For a published or commercial page, you'd need to enumerate each file + author + license — at which point Wikimedia API also returns this metadata via `iiprop=extmetadata`.

## Verification

After you've assembled your image URL list, optionally batch-check them with a HEAD curl:

```bash
for url in $URLS; do
  status=$(curl -s -o /dev/null -w "%{http_code}" -A "Mozilla/5.0" "$url")
  echo "$status  $url"
done
```

200 = good. 429 = rate-limited (works in real browsers though). 404 = the URL is wrong, look it up again. The page's inline JS has an `onerror` fallback that swaps to a striped placeholder if an image fails to load — but rely on it only as a safety net, not as a substitute for verification.
