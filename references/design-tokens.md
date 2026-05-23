# Design Tokens

The Airbnb-inspired design language. Paste these tokens at the top of `<style>` in every page. **Don't deviate from these values** — the system is designed around them and substituting random shades or sizes breaks the visual coherence.

The reference HTML at `assets/reference-single.html` has these baked in. When you build, copy the entire `<style>` block from the reference and only swap the per-plan accent color (`--lahaul` in the Manali file) to match the destination — see `color-accents.md`.

## CSS variables

```css
:root {
  /* Brand */
  --primary: #ff385c;          /* Airbnb Rausch — primary CTAs, single accent moments */
  --primary-active: #e00b41;
  --primary-soft: #ffe5eb;

  /* Per-plan accent — swap to the destination's color, keep the *-soft pair */
  --lahaul: #6d4c97;           /* example: Lahauli purple */
  --lahaul-soft: #f0e9fa;

  /* Surface */
  --canvas: #ffffff;
  --surface-soft: #f7f7f7;
  --surface-strong: #f2f2f2;
  --hairline: #dddddd;
  --hairline-soft: #ebebeb;

  /* Ink */
  --ink: #222222;
  --body: #3f3f3f;
  --muted: #6a6a6a;
  --muted-soft: #929292;

  /* Semantic */
  --warn: #c13515;
  --warn-bg: #fff4ef;
  --ok: #1f7a3a;
  --ok-bg: #ecf7ef;
  --info: #1e5fc1;
  --info-bg: #eaf2fd;

  /* Spacing — 4px base */
  --s-xxs: 2px;
  --s-xs: 4px;
  --s-sm: 8px;
  --s-md: 12px;
  --s-base: 16px;
  --s-lg: 24px;
  --s-xl: 32px;
  --s-xxl: 48px;
  --s-section: 64px;

  /* Radii */
  --r-xs: 4px;
  --r-sm: 8px;    /* buttons */
  --r-md: 14px;   /* cards */
  --r-lg: 20px;
  --r-xl: 32px;
  --r-full: 9999px;  /* pills, search bars, badges */

  /* Type stack */
  --sans: 'Inter', 'Airbnb Cereal VF', -apple-system, system-ui, Roboto, "Helvetica Neue", sans-serif;

  /* The single shadow tier */
  --elev: rgba(0,0,0,0.02) 0 0 0 1px,
          rgba(0,0,0,0.04) 0 2px 6px 0,
          rgba(0,0,0,0.10) 0 4px 8px 0;
}
```

## Type scale

| Token | Size | Weight | Use |
|---|---|---|---|
| h1 | `clamp(34px, 6.5vw, 64px)` | 700 | Hero title only |
| h2 | `clamp(24px, 3.5vw, 36px)` | 700 | Section titles |
| h3 | 21px | 700 | Card titles |
| h4 | 16px | 600 | Sub-headers |
| body | 16px | 400 | Default running text |
| lead | 18px | 400 | Hero sub-copy |
| caption | 14px | 500 | Card meta lines |
| eyebrow | 11px | 700 / uppercase / 0.12em letter-spacing | Section eyebrow labels |
| micro | 10–11px | 600–700 | Stat labels, chip text |

**Letter-spacing:** h1 uses `-0.035em`, h2 uses `-0.025em`, body has subtle `-0.005em`. Tabular numerals on stat displays via `font-feature-settings: "tnum" 1`.

**Line-height:** display 1.05–1.2, body 1.5, callouts 1.55, captions 1.43.

## Load Inter

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
```

`Airbnb Cereal VF` is the original face but it's licensed — Inter is the cleanest open substitute and the rest of the system is designed to work with it.

## Breakpoints

```css
@media (max-width: 880px) { /* top nav collapses, hero stacks, body stacks, gem grid 3→2 */ }
@media (max-width: 720px) { /* stays grid 2→1, food 3→2 */ }
@media (max-width: 600px) { /* wrap padding tightens, ratings 4→2, photo strip figs 260px, nav 72→64px */ }
@media (max-width: 480px) { /* itin row reflow, food 2→1, weather 4→2 */ }
```

## Layout primitives

```css
.wrap { max-width: 1180px; margin: 0 auto; padding: 0 var(--s-lg); }
@media (max-width: 600px) { .wrap { padding: 0 var(--s-base); } }

section { padding: var(--s-section) 0; }
@media (max-width: 600px) { section { padding: var(--s-xxl) 0; } }
```

## Touch + scroll

Always include on `html, body`:
```css
overflow-x: hidden;  /* the negative-margin photo strip bleeds otherwise */
```

And `html`:
```css
scroll-behavior: smooth;
scroll-padding-top: 88px;  /* keeps anchor jumps below the sticky nav */
```

At ≤880px reduce `scroll-padding-top` to 72px to match the shorter mobile nav.

## The single shadow

`--elev` is used on:
- Hover state of property/plan/gem cards
- Floating badges over photos
- Dropdowns (if you add any)

Don't introduce a second shadow tier — depth in this system comes from white-on-white surfaces, rounded clipping, and photography, not stacked elevations.

## Anti-patterns

- ❌ Two-tone gradients except in `.weather-tile` (gentle accent→surface-soft)
- ❌ Saturated colors elsewhere (only `--primary` Rausch + the per-plan accent)
- ❌ Sharp corners (other than the body grid itself)
- ❌ Heavy display weights (>700) — modest weights are the point
- ❌ Loading skeleton states — fall back to the striped `.ph-fallback` class only
- ❌ Multiple shadow tiers
