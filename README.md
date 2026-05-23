# wander-list

A Claude skill that generates beautiful, interactive HTML travel-planning pages in an Airbnb-inspired design language. Two output modes — a single-destination deep-dive, or a multi-destination comparison page.

## What it does

Given a destination (or a list of destinations), trip dates, traveler details, and a budget, the skill produces **one self-contained `index.html`** the user can drag straight onto Netlify Drop. No build step. No dependencies beyond Google Fonts and Wikimedia Commons images.

The page covers:

- **Hero** with date strip + 2×2 photo collage
- **Overview** with stats, route pills, 4-card rating tile (Effort / Cost / Awe / Risk)
- **Horizontal photo strip** — 10-15 Wikimedia-sourced images
- **Day-by-day itinerary** with altitude profile chart + safety/alternate-shape callouts
- **Hidden gems** grid — places less mainstream tourists go
- **Stays** with budget / mid / splurge picks per stop
- **Food** dish cards with regional tags + concrete restaurant picks per town
- **Date-specific weather grid** (8 cells, one per day, color-coded rain risk)
- **Cost breakdown** + **pack list**
- (Compare mode) **Comparison matrix** + **safety table** + **tally cards** + **ranked verdict**

All photos are sourced from Wikimedia Commons via the API — never hallucinated. The skill includes a `find_wikimedia_image.sh` helper that searches the Commons file namespace and resolves canonical URLs in one call.

## Design language

Built on the [Airbnb design system](https://airbnb.design/) — clean white canvas, single Rausch (`#ff385c`) accent used sparingly, modest type weights, rounded card corners, single shadow tier, generous whitespace. Inter (Google Fonts) substitutes for the licensed Airbnb Cereal VF.

Each destination/plan gets its own accent color (proven palette: Lahaul purple `#6d4c97`, river teal `#1d6f8a`, sandy amber `#b96a1a`, forest green `#2d7a4f`, Luxe purple `#460479`, magenta `#92174d`).

Mobile-responsive with four breakpoints (880px / 720px / 600px / 480px). Touch targets ≥48px. Scroll-snap on the photo strip + nav tabs. `overflow-x: hidden` to prevent bleed from negative-margin sections.

## Installation

User-level (recommended):

```bash
cd ~/.claude/skills
git clone https://github.com/<your-handle>/wander-list.git
```

Or, fork this repo into your own and clone there.

The skill registers itself with Claude on next startup. Confirm with `/skills` or look for `wander-list` in the available-skills list.

## Usage

Just ask Claude to help plan or compare trips. The skill auto-triggers on phrasings like:

- "Plan a trip to Spiti for the last week of October"
- "Compare Coorg vs Wayanad for a 4-day December weekend"
- "Build me a travel HTML for our Tirthan trip"
- "I'm planning a 7-night Ladakh trip — help me decide between Hanle and Nubra"
- "Make a one-pager for my upcoming Lahaul ride"

The skill will ask 3–4 clarifying questions about mode, destinations, dates, budget, and travel style; research current weather / logistics / costs; source images; then build the page.

## Output location

The skill **never saves to `/tmp/`** (macOS clears it). Defaults to `~/Desktop/<trip-name>/index.html` or asks the user for a path.

## Files

```
wander-list/
├── SKILL.md                          Main entry — workflow + decisions
├── README.md                         This file
├── references/
│   ├── design-tokens.md              CSS variables, type scale, breakpoints
│   ├── section-anatomy.md            HTML structure for each section
│   ├── compare-mode.md               Multi-destination structure
│   ├── color-accents.md              Per-destination color palette
│   ├── wikimedia-images.md           API + image search patterns
│   ├── clarifying-questions.md       AskUserQuestion templates
│   └── copy-and-tone.md              Voice options + callout examples
├── assets/
│   └── reference-single.html         Gold-reference page (Manali → Jispa, the original)
└── scripts/
    └── find_wikimedia_image.sh       Wikimedia API search + URL resolver
```

## Example output

The reference at `assets/reference-single.html` is a real shipped page: a 7-night Manali → Sissu → Keylong → Jispa trip via the Atal Tunnel, with detours to Naggar, Sethan, Trilokinath. It's the gold standard the skill produces.

Open it in any browser — drag and drop onto Netlify Drop and it's live.

## Credits

Design language inspired by Airbnb's public design system. Images all CC-licensed from [Wikimedia Commons](https://commons.wikimedia.org). The skill was developed iteratively across a single, long Claude Code session, with each design decision tested against real trip planning needs.

## License

MIT — fork, remix, ship trip pages.
