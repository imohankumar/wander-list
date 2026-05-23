# Compare-mode anatomy

Multi-destination comparison page. Use when the user has 2–6 destinations and wants to weigh them against each other. Adds five new structures on top of the single-destination anatomy.

## Page architecture

```
Top nav (sticky, with one tab per plan + Compare + Verdict)
↓
Hero (overview-focused — not destination-specific)
↓
Overview section:
  - Section head
  - At-a-glance plan card grid (one card per plan)
  - Full comparison matrix
↓
Plan 1 deep-dive (full single-destination anatomy)
↓
Plan 2 deep-dive
↓
... (Plan N)
↓
Compare section (the new big one)
↓
Verdict section
↓
Footer
```

## 1. Hero changes

Instead of one destination's pitch, the hero pitches the act of comparing:

```html
<h1>{N} {regions}.<br />One week.<br /><span class="accent">Pick one.</span></h1>
<p class="lead">{N} shortlisted trips — {one-line each}. Same dates. Same budget. Very different trips. This page has everything you need to choose.</p>
```

Hero collage: 4 cells representing 4 of the strongest destination shots. If you have 5+ plans, skip showing them all — pick the 4 most visually distinct.

## 2. At-a-glance plan card grid

```html
<div class="glance">
  <a class="plan-card" href="#plan-1">
    <div class="photo" style="background-image:url('...');">
      <span class="badge" style="color:var(--accent-1)">High altitude</span>
    </div>
    <div class="meta">
      <h3>Plan 1 · {Name}</h3>
      <div class="where">{region · altitude · descriptor}</div>
      <p style="font-size:14px; color:var(--body); margin:0;">{2-sentence pitch}</p>
      <div class="stats">
        <div class="stat"><div class="k">Effort</div><div class="meter warn"><span class="on"></span>...</div></div>
        <div class="stat"><div class="k">Cost / pp</div><div class="v">~₹{n}k</div></div>
        <div class="stat"><div class="k">Altitude</div><div class="v">{ft}</div></div>
      </div>
    </div>
  </a>
  <!-- one .plan-card per destination -->
</div>
```

CSS for the grid:
```css
.glance { display: grid; grid-template-columns: repeat(3, 1fr); gap: var(--s-lg); }
@media (max-width: 960px) { .glance { grid-template-columns: repeat(2, 1fr); } }
@media (max-width: 600px) { .glance { grid-template-columns: 1fr; } }
```

For 4 plans use a 2×2 layout (grid-template-columns: repeat(2, 1fr)). For 5+ plans go 3-up.

## 3. Comparison matrix

```html
<h3 style="margin-top: var(--s-xxl);">Side-by-side</h3>
<p style="color:var(--muted); font-size:14px;">★ marks where a plan wins on that row.</p>
<div class="matrix-wrap">
  <table class="matrix">
    <thead>
      <tr>
        <th></th>
        <th class="col-1">Plan 1 · {Name}</th>
        <th class="col-2">Plan 2 · {Name}</th>
        <!-- one col per plan -->
      </tr>
    </thead>
    <tbody>
      <tr>
        <td class="row-label">Cost (per person)</td>
        <td>~₹37,800</td>
        <td class="win">~₹32,650</td>
        <!-- .win adds green tint + ★ marker -->
      </tr>
      <!-- ~13 rows -->
    </tbody>
  </table>
</div>
```

Suggested rows (in this order):
1. Cost (per person)
2. Travel days (in transit)
3. Highest sleeping altitude
4. Acclimatization needed
5. Permits
6. Risk of plan collapsing
7. Buffer days if something goes wrong
8. Star moment
9. Pace (one descriptor)
10. Fitness demand
11. Transport style
12. Weather risk
13. Vegetarian food (or other dietary)

CSS:
```css
.matrix-wrap { overflow-x: auto; -webkit-overflow-scrolling: touch; }
.matrix { width: 100%; border-collapse: collapse; font-size: 14px; min-width: {880px for 3 plans, 1040px for 5}; }
.matrix th, .matrix td { text-align: left; padding: var(--s-base) var(--s-md); border-bottom: 1px solid var(--hairline-soft); vertical-align: top; }
.matrix th { font-weight: 700; font-size: 13px; color: var(--muted); text-transform: uppercase; letter-spacing: 0.06em; border-bottom: 1px solid var(--hairline); }
.matrix th.col-1 { color: var(--accent-1); }  /* per-plan colored headers */
.matrix td.row-label { font-weight: 700; color: var(--ink); width: 200px; }
.matrix td.win { background: var(--ok-bg); position: relative; }
.matrix td.win::after { content: "★"; position: absolute; top: 10px; right: 12px; color: var(--ok); font-size: 12px; }
```

## 4. Per-plan deep-dives

Each plan gets a full single-destination section (see `section-anatomy.md`). Wrap each in:

```html
<section class="plan-section accent-name alt" id="{plan-id}">
  <div class="wrap">
    <div class="plan-head">
      <div>
        <div class="plan-num"><span class="dot"></span>Plan 0{N} · {short tagline}</div>
        <h2 class="plan-title">{Destination}</h2>
        <p class="lead">{2–3 sentence pitch}</p>
        <div class="plan-route"><!-- route pills --></div>
      </div>
      <div>
        <div class="ratings"><!-- 4 rating cards --></div>
      </div>
    </div>

    <div class="photo-strip"><!-- 10-15 figures --></div>

    <div class="plan-body">
      <!-- itinerary + sidebar -->
    </div>
  </div>
</section>
```

The `.alt` class flips the section background to `surface-soft` so plans alternate canvas/soft visually as you scroll.

## 5. Compare section (the centerpiece)

Sits between the last plan section and the Verdict. Three sub-blocks: weather grid, safety table, tally cards.

### 5a. Weather stack — one row per plan

```html
<section class="plan-section" id="compare" style="background: var(--canvas);">
  <div class="wrap">
    <span class="eyebrow">All {N} — side by side</span>
    <h2>Weather + safety, compared across every plan.</h2>
    <p class="lead">Same dates, same week, {N} very different profiles.</p>

    <h3 style="margin-top: var(--s-xl);">Weather · {start} → {end}, {year}</h3>
    <p style="color: var(--muted); font-size: 13px;">Daytime high / nighttime low in °C, with rain probability. Left border: 🟢 dry · 🔵 moderate · 🟠 rain risk.</p>

    <div class="wx-stack">
      <div class="wx-row plan-1">
        <div class="wx-label">
          <span class="dot"></span>Plan 1 · {Name}
          <span class="sub">· {one-line climate descriptor}</span>
        </div>
        <div class="wx-grid">
          <!-- 8 wx-cells, one per day, each with data-rain="dry|mid|wet" -->
        </div>
      </div>
      <!-- one wx-row per plan -->
    </div>
  </div>
</section>
```

CSS for the stack:
```css
.wx-stack { display: flex; flex-direction: column; gap: var(--s-lg); margin-top: var(--s-lg); }
.wx-row {
  background: var(--canvas);
  border: 1px solid var(--hairline);
  border-radius: var(--r-md);
  padding: var(--s-base);
}
.wx-row .wx-label {
  display: flex; align-items: center; gap: var(--s-sm);
  font-size: 13px; font-weight: 700;
  margin-bottom: var(--s-sm);
}
.wx-row .wx-label .dot { width: 10px; height: 10px; border-radius: 50%; }
.wx-row .wx-label .sub { color: var(--muted); font-weight: 500; font-size: 12px; }
.wx-row .wx-grid { margin-top: 0; background: var(--surface-soft); }
.wx-row.plan-1 .dot { background: var(--accent-1); }
.wx-row.plan-2 .dot { background: var(--accent-2); }
/* etc */
```

### 5b. Safety table — N+1 columns

```html
<div class="safety-compare">
  <h3>Safer or trickier? · all {N} plans, every axis</h3>
  <p class="sub">Same risk axes graded across all {N} trips. Green = safest plan on that row. Ties allowed.</p>

  <div class="safety-row head">
    <div class="axis">Risk axis</div>
    <div class="col" style="color:var(--accent-1);">Plan 1 · {Name}</div>
    <div class="col" style="color:var(--accent-2);">Plan 2 · {Name}</div>
    <!-- etc -->
  </div>

  <div class="safety-row">
    <div class="axis">Highest sleeping altitude</div>
    <div class="col" data-plan="Plan 1">{value}</div>
    <div class="col win" data-plan="Plan 2">{value}</div>
    <!-- data-plan attribute used in mobile reflow -->
  </div>
  <!-- ~12 risk axes -->

  <div class="safety-row" style="background: var(--ok-bg);">
    <div class="axis" style="color: var(--ok);">Bottom line</div>
    <div class="col">{1-line summary for plan 1}</div>
    <!-- etc -->
  </div>
</div>
```

Suggested risk axes (in this order):
1. Highest sleeping altitude
2. Days at altitude (sleep above 13,000 ft)
3. Highest pass crossed
4. Cold exposure (lowest night)
5. Rain risk during dates
6. Distance from emergency help
7. Total ride distance
8. Fuel availability
9. Permit complexity
10. Risk of plan collapsing
11. Buffer days
12. Trickiest single moment
13. Bottom line (green-tinted summary row)

CSS — grid scales with plan count:
```css
.safety-row {
  display: grid;
  grid-template-columns: 1.2fr repeat({N}, 1fr);  /* swap N */
  gap: var(--s-sm);
  padding: var(--s-base) var(--s-lg);
  border-top: 1px solid var(--hairline-soft);
  font-size: 12px;
}
@media (max-width: 1024px) {
  .safety-row { grid-template-columns: 1fr; gap: var(--s-xs); }
  .safety-row .col::before {
    content: attr(data-plan);
    display: block;
    font-size: 10px; font-weight: 700;
    text-transform: uppercase; letter-spacing: 0.06em;
    color: var(--muted);
    margin-bottom: 2px;
  }
  .safety-row.head { display: none; }  /* head row hides; per-cell data-plan label replaces it */
}
.safety-row .col.win { color: var(--ok); }
.safety-row .col.win b { color: var(--ok); }
```

The mobile reflow uses `data-plan` attribute → CSS `::before` content. Critical for keeping context on small screens.

### 5c. Tally cards

A skimmable summary of the safety analysis:

```html
<div class="tally-grid">
  <div class="info-card" style="text-align: center; padding: var(--s-lg);">
    <div style="font-size: 11px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.08em; color: var(--muted);">Safest plan</div>
    <div style="font-size: 22px; font-weight: 700; color: var(--accent-3); margin-top: 4px;">{Plan name}</div>
    <div style="font-size: 12px; color: var(--muted); margin-top: 4px;">Wins {N} of 12 risk axes</div>
  </div>
  <!-- 4–5 tally cards: Safest / Cheapest / Best weather / Most awe / Trickiest -->
</div>
```

CSS scales with card count:
```css
.tally-grid {
  display: grid;
  grid-template-columns: repeat({N}, 1fr);
  gap: var(--s-md);
}
@media (max-width: 1100px) { .tally-grid { grid-template-columns: repeat(3, 1fr); } }
@media (max-width: 720px) { .tally-grid { grid-template-columns: repeat(2, 1fr); } }
@media (max-width: 480px) { .tally-grid { grid-template-columns: 1fr; } }
```

## 6. Verdict section

```html
<section class="verdict" id="verdict">
  <div class="wrap">
    <span class="eyebrow" style="color: rgba(255,255,255,0.6);">The honest read</span>
    <h2>So — which one?</h2>
    <p class="lead" style="max-width: 760px; color: rgba(255,255,255,0.8);">All {N} are real trips. The question isn't which is "best" — it's which fits the week you actually have.</p>

    <div class="winner">
      <div class="num">0{N}</div>
      <div class="text">
        <h3>{Plan name} · the {framing}.</h3>
        <p>{2-3 sentences on why this is the top pick}</p>
      </div>
      <div class="rec">Top pick</div>
    </div>
    <!-- one .winner per plan, in order of recommendation -->

    <div class="decide">
      <h4>Match yourself</h4>
      <div class="decide-grid">
        <div class="decide-card">
          <h5>If you're feeling…</h5>
          <p><b>{mood}</b> → {Plan name}. {one-line why}</p>
        </div>
        <!-- one card per plan -->
      </div>
    </div>
  </div>
</section>
```

The verdict section is **dark** (background: var(--ink), white text). This is intentional — it's the moment of truth in the page.

Rank labels (suggest one per plan):
- `Top pick` — the genuine winner
- `Bold pick` — the highest-awe option for adventurous travelers
- `Value pick` — best cost-to-experience
- `Cultural pick` — deepest cultural depth
- `Easy pick` — lowest stress
- `Defer` — don't do this trip this window (with reason)

## Notes on scaling to N plans

| N plans | Overview grid | Matrix min-width | Safety cols |
|---|---|---|---|
| 2 | 2-col | 880px | `1.3fr repeat(2, 1fr)` |
| 3 | 3-col | 880px | `1.3fr repeat(3, 1fr)` |
| 4 | 2×2 | 1040px | `1.3fr repeat(4, 1fr)` |
| 5 | 3-col (3+2) | 1040px | `1.2fr repeat(5, 1fr)` |
| 6 | 3-col (3+3) | 1200px | `1.1fr repeat(6, 1fr)` |

Beyond 6 plans, the matrix gets unreadable. Consider splitting into two pages or asking the user to narrow first.
