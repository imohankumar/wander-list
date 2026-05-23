---
name: wander-list
description: Builds a beautiful, interactive HTML travel-planning page in an Airbnb-inspired design language — either a single-destination deep-dive (itinerary, hidden gems, stays, food, weather, costs) or a multi-destination comparison page (matrix, safety table, tally cards, verdict). Outputs one self-contained `index.html` the user can drop straight onto Netlify. Use this skill whenever a user wants to plan a trip, compare destinations, build an itinerary, make a travel HTML page, draft a shareable trip document, or says things like "plan a trip to X", "compare A vs B for travel", "create an itinerary for [place]", "I'm planning a trip in <month>", "build me a travel page", "make a trip blueprint", "help me decide between these destinations", or shares a list of places they're considering. Trigger this skill even if the user doesn't say "HTML" explicitly — any request to organize trip research into a shareable visual document, weigh multiple travel options against each other, or produce a designed itinerary should fire this skill. Don't hand-roll travel HTML pages from scratch when this skill exists.
---

# wander-list

Generates interactive HTML travel-planning pages in an Airbnb-inspired design language. Two output shapes:

1. **Single-destination deep-dive** — one page about one trip. Sections: hero, overview, itinerary, hidden gems, stays, food, weather, costs, packing.
2. **Multi-destination comparison** — one page comparing 2–6 trip options. Adds: at-a-glance card grid, full comparison matrix, per-destination deep-dives, a unified Compare section (weather grid + safety table + tally cards), and a verdict with ranked picks.

The output is always **one self-contained `index.html`** with inline CSS/JS and Wikimedia-hosted images. The user can drag it onto Netlify Drop with zero build step.

## Workflow

Follow these steps in order. Each step has its own reference file with details.

### 1. Clarify scope before researching

Use `AskUserQuestion` to nail down:

1. **Mode** — single deep-dive or multi-destination compare? If they listed multiple places, default to compare.
2. **Destinations** — explicit list. For each, the rough region (so weather/altitude research is right).
3. **Dates** — exact dates if possible. Weather and itinerary day-by-day depend on this.
4. **Travelers + budget band** — per person, currency-specific. Affects which stays + transport tier you write.
5. **Travel style** — bike (Royal Enfield), shared cab, private SUV, public transport, flexible.
6. **Hard constraints** — return-by-date, altitude concerns, dietary restrictions, group fitness range.
7. **Tone** — keep personal voice/inside jokes/named travelers, or write generic for a wider audience.

Don't ask more than 4 questions per `AskUserQuestion` call. See `references/clarifying-questions.md` for tested question phrasings.

### 2. Research the destinations

For every destination, gather:

- **Logistics** — flights (BLR↔DEL or equivalent + onward), trains, Volvo/HRTC buses, road condition, opening windows for high passes
- **Weather** — daytime highs, nighttime lows, rain probability per day across the trip window
- **Altitude profile** — sleeping altitude per night, pass crossings, acclimatization needs
- **Permits** — what's required, where to apply, lead time, cost
- **8–12 sights** — including 3–5 "hidden gems" (places less mainstream tourists go)
- **4–6 dishes / regional cuisine** — what to order, where to find it
- **3–5 stays per stop** — budget / mid-range / splurge tiers with INR/USD prices
- **Star moment** — the one thing that makes this trip worth doing

Use WebSearch + WebFetch for current data. For altitude, climate norms, road status, prefer authoritative sources (BRO, official tourism boards, recent travel reports).

### 3. Source verified images

**Never hallucinate image URLs — they 404 and break the page.** All images must come from Wikimedia Commons via the API.

Use the bundled helper script:

```bash
bash ~/.claude/skills/wander-list/scripts/find_wikimedia_image.sh "Hanle Monastery"
```

The script searches the Commons file namespace, returns top results, and resolves canonical `upload.wikimedia.org/...` URLs you can drop straight into `<img src>` or `background-image: url(...)`. See `references/wikimedia-images.md` for the raw API endpoints if you need to script something custom.

Target **10–15 images per destination** (more for compare mode — each plan needs its own photo strip). For food, aim for **6–8 dish images** with regional tags.

### 4. Build the HTML

Don't start from a blank page. Use `assets/reference-single.html` as the base — it's the gold reference, a real shipped trip page with all CSS tokens, breakpoints, and section structure intact. Strip the Manali→Jispa content and replace with your destination's research.

Section structure (single-destination):

- Sticky top nav with brand + 6 anchor tabs (Overview / Itinerary / Hidden gems / Stays / Food / Weather)
- Hero with date strip, route pills, and a 2×2 photo collage of signature shots
- Overview section: 4-stat row (cost / ride distance / highest sleep / buffer days), route pills, 4-card rating tile (Effort, Cost, Awe, Risk — each `data-tone="good|warn|hot|lahaul"` and a 5-segment dot meter)
- Horizontal photo strip (10–15 figures, scroll-snap, scroll-bleed via negative margins)
- Two-column body: day-by-day itinerary (with altitude profile chart + lahaul/ok/warn callouts) on the left; cost card + weather tile + demands card + packing chips on the right
- Hidden gems section: 3-column responsive grid of `.gem` cards with 16:10 photos
- Stays section: 2-column grid, one `.stay` card per stop with 3 tier picks each
- Food section: 4-column grid of `.food` dish cards, plus a concrete "where to eat" callout listing restaurants per town
- Weather section: 8-cell `.wx-grid` (one per day) with daytime high / nighttime low / rain % / location, color-coded left borders
- Credit footer

For compare mode, see `references/compare-mode.md` — it adds plan cards, matrix, per-plan accent colors, and the unified Compare section with stacked weather rows + safety table + tally cards.

### 5. Save to a durable path

**Never save to `/tmp/`** — macOS clears it periodically and entire trip pages get wiped. Default to:

- `~/Desktop/<trip-name>/index.html` (most visible)
- `~/Documents/<trip-name>/index.html` (more organized)
- The user's specified path if they have one

Always confirm the save location with the user if not obvious.

### 6. Verify + reveal

After writing:

1. Run a tag-balance check via Python regex (search for unbalanced section/div/figure/p tags)
2. Confirm all image URLs are real (the `onerror` fallback should be in place too as belt-and-braces)
3. Open in browser: `open <path>`
4. Reveal in Finder: `open -R <path>`

### 7. Iterate

Trips are personal. Expect the user to come back with: swap photos, tighten budget by X%, add a detour, change tone, switch a winning plan. Make small targeted edits, re-verify, reload. Don't rewrite the file from scratch unless the structure has fundamentally changed.

## Design language

The look is **Airbnb-inspired** — clean white canvas, single Rausch (#ff385c) accent used sparingly, modest type weights, rounded card corners, generous whitespace, single shadow tier. See `references/design-tokens.md` for the full CSS variable set, breakpoints, and the type scale.

Each destination/plan gets a per-plan accent color so it's visually distinct across the page. See `references/color-accents.md` for the suggested palette and how to pick one for a new destination.

## Tone

Two registers, user's choice (asked in step 1):

- **Personal voice** — opinionated, named travelers ("Mohan and Rajesh"), inside jokes (1 real / 1 fake), warm-but-direct copy. Footer credit reflects who actually did the work.
- **Generic voice** — neutral, second-person, no named travelers, polished for a wider audience.

See `references/copy-and-tone.md` for examples of both, including how the "callout" boxes (warn / ok / info / lahaul-accent) should sound.

## Mobile

Always responsive. Breakpoints baked into the reference CSS:

- **880px** — top nav collapses to horizontal scroll-snap, hero grid stacks 1-up, body stacks 1-up, gem grid 3→2, weather grid 8→4
- **720px** — stays grid 2→1, food 3→2
- **600px** — wrap padding tightens, ratings 4→2, photo strip figures narrow to 260px, nav height 72→64px
- **480px** — itinerary rows reflow (altitude badge wraps to its own line), food grid 2→1, weather 4→2

Mobile touch targets: ≥48px on primary CTAs. Nav tabs use `scroll-snap-type: x mandatory` for thumb-flick navigation. `overflow-x: hidden` on `html/body` prevents bleed from the negative-margin photo strip.

## Common pitfalls

- **Hallucinated image URLs.** Always verify via Wikimedia API. The reference HTML's `onerror` fallback adds a striped placeholder if an image 404s, so the page never breaks visibly — but rely on it only as a safety net.
- **Saving to /tmp.** macOS clears it. Use `~/Desktop/<name>/` or `~/Documents/<name>/`.
- **Over-promising in copy.** Be honest about altitude risk, weather windows, pass closures. The reference style flags risks in `.callout.warn` blocks and gives the trip "do-it-anyway / save-for-later" guidance directly.
- **Letting compare mode get cluttered.** If you have 5+ plans, the matrix wants `min-width: 1040px` (horizontal scroll on mobile) and the safety-row CSS needs `grid-template-columns: 1.2fr repeat(N, 1fr)`. Tally cards should reflow `5→3→2→1` columns on shrinking widths.
- **Photos at original Wikimedia resolution.** Some are 4000×3000 — fine on wifi, heavy on mobile data. Mention this to the user if they're hosting on slow infra.

## File reference

```
~/.claude/skills/wander-list/
├── SKILL.md                          (this file)
├── README.md                         (for the GitHub repo)
├── references/
│   ├── design-tokens.md              CSS variables, type scale, breakpoints
│   ├── section-anatomy.md            HTML structure for each section
│   ├── compare-mode.md               Additional structure for multi-destination pages
│   ├── color-accents.md              Suggested per-destination accent palette
│   ├── wikimedia-images.md           API endpoints + image-search patterns
│   ├── clarifying-questions.md       Tested AskUserQuestion templates
│   └── copy-and-tone.md              Voice options + callout copy examples
├── assets/
│   └── reference-single.html         Gold-reference single-destination page (the Manali→Jispa trip)
└── scripts/
    └── find_wikimedia_image.sh       Search Wikimedia Commons + resolve canonical URL
```

Read the references on-demand. SKILL.md stays the orientation file; details live in the bundled reference docs.
