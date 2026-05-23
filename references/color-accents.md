# Per-plan accent colors

Each destination gets its own accent color so the page reads as a curated set rather than a wall of beige. The system uses one **primary brand color** (Airbnb Rausch `#ff385c`) plus one accent per destination.

## Color philosophy

- **Deeply saturated, not pastel** — these colors live on white canvas and need to hold their weight
- **Different hues, not different lightnesses** — five purples in slightly different shades reads as a mistake
- **Tied to the destination** when possible — desert browns for desert, river blues for rivers, forest greens for forests
- **Always a `*-soft` companion** — the same color at ~10% saturation/lightness, used for tinted backgrounds

## The proven palette

These six accents have been used in real shipped pages — all distinct, all designed for white canvas:

| Destination type | Token name | Hex | Soft companion | Vibe |
|---|---|---|---|---|
| High-altitude desert / Ladakh | `--leh` | `#460479` | `#ede5f5` | Luxe purple — "rarefied, special, depth" |
| Edge-of-map / adventurous | `--zanskar` | `#92174d` | `#f7e8ee` | Plus magenta — "hard, dramatic, raw" |
| Soft mountain village | `--munsiyari` | `#2d7a4f` | `#e6f0e9` | Forest green — "slow, breathable, alive" |
| Desert / dunes | `--nubra` | `#b96a1a` | `#fbeede` | Sandy amber — "warm, dry, golden" |
| River / forest valley | `--tirthan` | `#1d6f8a` | `#e8f3f6` | River teal — "wet, gentle, hidden" |
| Mountain pass / Lahaul | `--lahaul` | `#6d4c97` | `#f0e9fa` | Lahauli purple — "passage, transition" |

## Picking a color for a new destination

Match the **landscape feel**, not the brochure photo. A destination's color should feel like the place at noon, not at golden hour.

| If the place is… | Reach for… | Example hex |
|---|---|---|
| Cold high desert (Ladakh-ish) | Deep purple or plum | `#460479` |
| Hot desert (Rajasthan-ish) | Burnt amber or terra | `#b96a1a` or `#a8341a` |
| Coastal | Aqua or coral | `#0e7c8a` or `#e0735c` |
| Forest / village | Forest green or olive | `#2d7a4f` or `#5a6b3a` |
| River / lake-heavy | Teal or river-blue | `#1d6f8a` or `#3a6b8a` |
| Snow / glacier | Cool blue or muted slate | `#3a5673` or `#5d6b7a` |
| Cultural / temple-heavy | Saffron or deep red | `#a83a1a` or `#7a1a3a` |
| Generic mountain | Lahauli purple | `#6d4c97` |

## How to generate the `*-soft` companion

Lighten by ~90% (95L+ in HSL). Quick formula: take the base hex, push it close to white but keep a tint. Examples above use a manual tweak — you can also generate via:

```css
filter: opacity(0.08) saturate(0.5);  /* not exactly the same, but close visually */
```

Or just hand-pick by lightening 4 steps in any color picker. The point is the soft version is what you tint backgrounds, callout boxes, and altitude profile bars with — it should be almost-white-with-a-hint, not a pastel.

## Where the accent is used

In the page:

- Section's `.plan-num` eyebrow (the colored dot + label above the h2)
- Matrix column header
- Plan card's "badge" pill over the photo
- Weather grid row label dot
- Safety table column header
- Verdict winner number color
- Altitude profile bars (with the colored variant — `style="background:var(--accent)"`)

Each plan section also gets a class on the section that matches the color name:

```html
<section class="plan-section leh" id="leh">
<section class="plan-section nubra alt" id="nubra">  <!-- .alt flips bg to surface-soft -->
```

And the CSS:
```css
.plan-section.leh .plan-num { color: var(--leh); }
.plan-section.nubra .plan-num { color: var(--nubra); }
/* etc */
```

## Avoiding color collisions

If you have 5+ plans, make sure no two accents are within 30° hue of each other. The proven palette above spans:
- 280° (purple, --leh)
- 335° (magenta, --zanskar)
- 145° (green, --munsiyari)
- 30° (amber, --nubra)
- 200° (teal, --tirthan)
- 270° (lahaul) — *avoid this with --leh in the same page*

For a 5+ plan page that doesn't include Ladakh, swap `--lahaul` in for a Lahaul-specific stop and skip `--leh`.

## Don't

- ❌ Don't use the brand Rausch `#ff385c` as a destination accent — that's reserved for global CTAs
- ❌ Don't use pure black/gray as an accent — defeats the point
- ❌ Don't use very desaturated colors — they get lost on white canvas
- ❌ Don't try to match the destination's flag colors — flags are usually too saturated and tied to politics
