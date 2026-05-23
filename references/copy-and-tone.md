# Copy & tone

The skill produces pages people actually use — they share these with travel partners, look at them on a phone in a café, refer back to them mid-trip. The copy has to earn that.

## Tone registers — two presets

### Personal voice (default for personal trips)

Direct. Opinionated. Named travelers. Inside jokes. Owns its perspective.

Example hero copy (personal):
> Overnight Volvo to Manali, a Royal Enfield for the week, and a deliberately unhurried ride up the Lahaul side via the **Atal Tunnel**. **Sissu, Keylong, Jispa** — the three classic stops, plus the detours most people skip. The trip Rajesh actually shows up for.

Example callout (personal):
> **Why the Atal Tunnel route, not Rohtang.** Rohtang Pass (13,058 ft) requires a separate permit, often closes for snow/landslide into June, and is usually clogged with day-trippers. The **Atal Tunnel** is 9 km, lit, drained, open year-round. Time saved = ~3 hrs each way. The old Rohtang road is now lovely + empty if you ever want to go back for nostalgia — but use the tunnel for actual transit.

Example footer credit (personal):
> researched, written, costed, photographed, second-guessed and curated entirely by **{name}**. {Other name} did not contribute, did not plan, did not weigh in, did not check a single flight fare — and so, by his own choice, cannot take any credit for this plan.

### Generic voice (for sharing widely / client work / blog)

2nd person. Polished. No inside jokes. Restrained opinions.

Example hero copy (generic):
> An overnight bus to Manali, a Royal Enfield for the week, and a deliberately unhurried ride up the Lahaul side via the Atal Tunnel. Sissu, Keylong, Jispa — the three classic stops, plus the detours most travelers miss. A trip designed around slow days and real food.

Example callout (generic):
> **Why the Atal Tunnel route, not Rohtang.** Rohtang Pass (13,058 ft) requires a separate permit and often closes for snow into June. The Atal Tunnel — 9 km, lit, all-weather — opened in 2020 and removes the bottleneck entirely. The old Rohtang road remains beautiful for a nostalgia loop, but use the tunnel for actual transit.

Example footer (generic):
> Compiled for a 7-night window: May 30 → Jun 6, 2026 · Bangalore → 🏔️ → Bangalore. All photos: Wikimedia Commons, CC-licensed.

## Rules that apply to both registers

1. **Lead with the verdict.** Don't bury what you actually think. "This trip is the easiest of the five" is more useful than "this trip has many positive attributes."
2. **Numbers up front.** ₹33k, 280 km, 10,500 ft. Don't bury them in prose.
3. **Honest about risk.** Use `.callout.warn` blocks for real concerns. Don't soften them — the page is helping someone make a choice, not selling them.
4. **Specific over generic.** "Lazy Dog in Old Manali" beats "good cafés." "Naggar Castle (HPTDC heritage hotel)" beats "stay in a historic property."
5. **The reader is not stupid.** Don't over-explain. They know what altitude does. They know what monsoon means. Skip the 101 unless the reader specifically asked for it.

## Hero h1 — the single hardest line

Three patterns that work:

**The route summary**
> Manali → Jispa.
> Slow days,
> small valley.

**The contrast**
> Three Himalayas.
> One week.
> Pick one.

**The framing**
> The trip Rajesh
> actually shows up for.

Use line breaks (`<br/>`) and the accent color on the final phrase: `<span class="accent">…</span>`.

What to avoid:
- ❌ "Discover the magic of [place]" — corporate brochure
- ❌ "Your unforgettable journey awaits" — empty
- ❌ "[Place]: gateway to adventure" — cliché
- ❌ Anything with "epic" or "majestic"

## Day descriptions — the format

Each day in the itinerary follows this structure:

```
<b>{Action verb headline.}</b> {Sentence with one key number (km / hrs / altitude / ₹).} {Optional second sentence with the *one* thing they should know about this day.}
```

Examples:

> **Ride Manali → Sissu via Atal Tunnel.** ~40 km, ~1.5 hrs. The tunnel is 9.02 km of straight, lit, all-weather road — it has made this trip possible at any time of year.

> **Slow morning · ride Jispa → Manali.** ~90 km, ~4 hrs via Keylong → Sissu → Atal Tunnel. Last river stop at Tandi. Return bike at Manali ~14:00.

> **Settle in.** Sunrise on Panchachuli from your homestay balcony. Walk the village — Nanda Devi temple, Tribal Heritage Museum. Park the bike for the day; just breathe.

Use ` · ` (middle dot) to chain phrases inside a single sentence. Use **bold** sparingly, only for the lead phrase and one key number.

## Callout types and voice

| Class | Use for | Voice |
|---|---|---|
| `.callout` (info, blue) | Useful context that's not a warning | Neutral, direct |
| `.callout.warn` (red) | Safety / weather / route risks | Honest, slightly urgent. Bold the risk. |
| `.callout.ok` (green) | "Why this works" or positive framing | Confident, conclusive |
| `.callout.lahaul` (accent color) | Special detours, alternate shapes | Inviting, "if you want…" |

Examples:

**Warn:**
> **Biking at altitude · read this.** Hanle is 14,765 ft — oxygen deprivation impairs reflexes and the cold compounds it. **Skip the bike on Days 1–2** (acclim in Leh) and pick it up from Day 3. Carry a pulse oximeter and a spare jerry can — no fuel between Karu and Nyoma.

**OK:**
> **Why this window is the sweet spot.** Atal Tunnel: open year-round. Lahaul valleys: defrosted by mid-May. Pre-monsoon: doesn't reach Lahaul until late June. Tourist density: the big Delhi rush starts after Jun 7.

**Lahaul / accent:**
> **Alternative shape · the Chandratal big-day.** If you want one really ambitious day inside the relaxed week, swap Day Jun 4 for: Manali → Chandra Taal via Gramphu → Batal → Kunzum Pass (~120 km one-way, 6–7 hrs on rough track), camp at Batal or the lake. **Adds:** the moon lake at 14,100 ft. **Costs:** a hard day on a Bullet, less time at Jispa. Only do it if both of you actually want it.

## Phrases to avoid — in any register

- "Hidden gem" — overused. Use "less-Instagrammed" or "still quiet."
- "Off the beaten path" — same.
- "Soul of [place]" — empty phrase.
- "Must-do" / "must-see" — patronizing.
- "Authentic" — meaningless unless followed by something specific.
- "Picturesque" / "scenic" — describe what's actually there instead.
- Em dashes inside lists when a comma works — em dashes are for asides only.

## Phrases that work

- "Slow on purpose"
- "The {one specific moment} — that's the trip"
- "{Place} is more {X} than {Y} — that's the honest read"
- "Skip {bigger sight}, do {smaller sight} instead, here's why"
- "{Place} is built around {N km / N days / N stops}"
- "Cheapest of the {N}" / "Easiest of the {N}" / "Wins {N} of {M} risk axes"

## The pinned footer quote

Each page ends with a "pinned" quote that captures the trip's spirit. Make it short, slightly aphoristic, with attribution that hints at the page's voice.

Examples that have worked:

> "At some point, you have to choose. Trips don't pick themselves." — pinned, May 2026 ✦

> "The mountains don't care that you're tired. Plan accordingly." — pinned, October 2025 ✦

> "Three sites, two passes, one apricot orchard. That's a real trip." — pinned, June 2026 ✦

Use a `✦` (six-pointed star) at the end, not a `*` or `★`.

## Length discipline

Aim for these word counts:

| Section | Word count |
|---|---|
| Hero lead paragraph | 50–80 |
| Section "section-head" lead | 30–60 |
| Day description (single line in itin) | 25–50 |
| Gem card body | 25–40 |
| Stay card aside (the muted gray paragraph) | 15–30 |
| Food dish body | 20–35 |
| Callout body | 40–80 |

If a section's copy starts running long, it's usually because you're hedging. Cut hedges. Be more direct.
