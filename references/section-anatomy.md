# Section Anatomy — single-destination mode

Every single-destination page has the same 9 sections in the same order. The reference HTML at `assets/reference-single.html` is the gold copy — open it side-by-side when you're filling in a new destination.

## 1. Top nav (sticky)

```html
<nav class="top-nav">
  <a class="brand" href="#top">
    <svg viewBox="0 0 32 32" aria-hidden="true">
      <path d="M16 3 L26 28 L16 22 L6 28 Z" fill="#ff385c"/>
    </svg>
    June Trip
  </a>
  <ul class="nav-tabs">
    <li><a href="#overview" class="active">Overview</a></li>
    <li><a href="#itinerary">Itinerary</a></li>
    <li><a href="#hidden">Hidden gems</a></li>
    <li><a href="#stays">Stays</a></li>
    <li><a href="#food">Food</a></li>
    <li><a href="#weather">Weather</a></li>
  </ul>
  <div class="nav-cta">
    <span>{date range}</span>
    <strong>· {travelers}</strong>
  </div>
</nav>
```

The IntersectionObserver script at the bottom of the page highlights the active tab as you scroll.

## 2. Hero

```html
<header class="hero">
  <div class="wrap">
    <div class="hero-grid">
      <div>
        <div class="final-tag"><span class="pulse"></span>The final plan</div>
        <span class="eyebrow">{full date range}</span>
        <h1>{Destination}.<br />{Sub-title},<br /><span class="accent">{punchline}.</span></h1>
        <p class="lead">{2–3 sentence pitch — what the trip is, what the route looks like, the one signature word}</p>

        <div class="hero-meta">
          <div><b>{N nights}</b>away</div>
          <div><b>{travelers}</b>{descriptor}</div>
          <div><b>{₹cost}</b>per person, lean</div>
          <div><b>Home by {return date}</b>{evening, BLR}</div>
        </div>

        <div class="date-strip">
          <!-- 8 date cells, first + last get .start / .end class -->
        </div>
      </div>

      <div class="hero-collage">
        <!-- 4 cells (2×2), each with data-label + background-image -->
        <div data-label="..." style="background-image:url('...')"></div>
        <div data-label="..." style="background-image:url('...')"></div>
        <div data-label="..." style="background-image:url('...')"></div>
        <div data-label="..." style="background-image:url('...')"></div>
      </div>
    </div>
  </div>
</header>
```

Hero collage uses `aspect-ratio: 1/1` so the 2×2 stays square. On mobile (<880px) the grid stacks 1-up. Pick 4 of the strongest images — usually one signature shot per "moment" of the trip (e.g., starting town, midway sight, key vista, end point).

## 3. Overview

```html
<section id="overview">
  <div class="wrap">
    <div class="section-head">
      <span class="eyebrow">At a glance</span>
      <h2>{single-sentence headline}.</h2>
      <p class="lead">{paragraph framing}</p>
    </div>

    <div class="stat-row">
      <div class="stat"><div class="k">Total cost / pp</div><div class="v">₹{n}k</div></div>
      <div class="stat"><div class="k">Ride distance</div><div class="v">~{km}<small>km</small></div></div>
      <div class="stat"><div class="k">Highest sleep</div><div class="v">{ft}<small>ft</small></div></div>
      <div class="stat"><div class="k">Buffer days</div><div class="v">{n}</div></div>
    </div>

    <div class="plan-route">
      <span class="pill">BLR</span><span class="arrow">→</span>
      <span class="pill">Delhi</span><span class="arrow">→</span>
      <span class="pill">{stop 1}</span>
      <!-- etc -->
    </div>

    <div class="ratings">
      <div class="rating" data-tone="good">
        <div class="k">Effort</div>
        <div class="v">{n}<small>/5</small></div>
        <div class="rmeter"><span class="on"></span>...<span></span></div>
      </div>
      <!-- 4 cards total: Effort, Cost, Awe, Risk -->
    </div>
  </div>
</section>
```

`data-tone` options: `good` (green = low), `warn` (red = high), `hot` (Rausch = awe is great), `lahaul` or whatever the per-plan accent name is. Each rating has a 5-segment dot meter showing the score visually.

## 4. Photo strip

```html
<section style="padding-top:0;">
  <div class="wrap">
    <div class="photo-strip">
      <figure><div class="ph" style="background-image:url('...')"></div><figcaption>{1-line caption}</figcaption></figure>
      <!-- 10–15 figures total -->
    </div>
  </div>
</section>
```

The photo strip uses `scroll-snap-type: x mandatory`, horizontal overflow scroll, negative margins to bleed past `.wrap` on desktop (re-tightened on mobile). Each figure has fixed width (320px desktop / 260px mobile) and a `4:3` ph (photo cell).

**Curation order:** the photo strip should read like a journey, not a checklist. Open with the road/approach, then valley vistas, then specific sights, then the cultural detail (food/people/architecture) at the end.

## 5. Itinerary (two-column body)

```html
<section id="itinerary" style="background: var(--surface-soft); padding-top: var(--s-section);">
  <div class="wrap">
    <div class="section-head">
      <span class="eyebrow">Day by day</span>
      <h2>{week framing}.</h2>
      <p class="lead">{pace explanation}</p>
    </div>

    <div class="plan-body">
      <!-- left col: itinerary card + altitude profile + callouts -->
      <div>
        <div class="itin">
          <h3>Day-by-day</h3>
          <ul class="itin-list">
            <li>
              <div class="day">Sat<b>May 30</b></div>
              <div class="what"><b>{Headline.}</b> {Sentence describing the day.}</div>
              <div class="alt">{altitude or mode like "bus"}</div>
            </li>
            <!-- 1 li per day -->
          </ul>

          <div class="alt-profile">
            <!-- altitude bars, one per night -->
            <div class="alt-row"><div class="label">{date · place}</div><div class="bar"><span style="width:{%}"></span></div><div class="v">{ft}</div></div>
          </div>

          <div class="callout lahaul">{alternate-shape option}</div>
          <div class="callout ok">{why this route works}</div>
        </div>
      </div>

      <!-- right col: cost, weather, demands, packing -->
      <div class="info-stack">
        <div class="info-card">
          <h4>Cost · per person</h4>
          <!-- .kv rows -->
          <div class="total"><span class="k">Total / person</span><span class="v">₹{n}</span></div>
        </div>

        <div class="weather-tile">
          <!-- climate summary; the date-by-date grid goes in the Weather section below -->
        </div>

        <div class="info-card">
          <h4>What this trip demands</h4>
          <!-- fitness + altitude + prep paragraphs -->
        </div>

        <div class="remember">
          <h4>Don't forget · for the ride</h4>
          <div class="chips">
            <span class="chip"><span class="em">🪪</span>Driving licence</span>
            <!-- emoji chips -->
          </div>
        </div>
      </div>
    </div>
  </div>
</section>
```

`.itin-list li` is `grid-template-columns: 80px 1fr auto`. At ≤480px it becomes 2-col and the altitude badge wraps to its own line.

Callouts: `.callout` (info-blue default), `.callout.warn` (red, for safety flags), `.callout.ok` (green, for "why this works"), `.callout.lahaul` (accent, for alternate-shapes / special detours). Always bold the most important phrase inside.

## 6. Hidden gems

```html
<section id="hidden">
  <div class="wrap">
    <div class="section-head">
      <span class="eyebrow">Not on most itineraries</span>
      <h2>The places everyone else misses.</h2>
      <p class="lead">{why these matter — usually that they're not Instagrammed yet}</p>
    </div>

    <div class="gem-grid">
      <div class="gem">
        <div class="ph" style="background-image:url('...')"></div>
        <div class="body">
          <span class="tag">{region · distance from main route}</span>
          <h4>{Name}</h4>
          <p>{2-line description with "you'll probably have it to yourself" angle}</p>
        </div>
      </div>
      <!-- 6–9 gems -->
    </div>
  </div>
</section>
```

Each gem card has a 16:10 photo and a tag (e.g., "Lahaul · 5 km from Sissu"). Aim for 6–9 gems. Mix of: monasteries, river confluences, forts, hot springs, weaver villages, ancient temples — anything older than 1900 or culturally distinct that hasn't been done to death on Instagram.

## 7. Stays

```html
<section id="stays" style="background: var(--surface-soft);">
  <div class="wrap">
    <div class="section-head">
      <span class="eyebrow">Where to sleep</span>
      <h2>Stays · curated, three tiers per stop.</h2>
      <p class="lead">{booking lead time advice}</p>
    </div>

    <div class="stay-grid">
      <div class="stay">
        <h4><span class="dot"></span>{Town}</h4>
        <div class="loc">{N nights · context}</div>
        <div class="picks">
          <div class="pick">
            <span class="tier">Budget</span>
            <span class="name">{Hotel name}</span>
            <span class="price">₹{n}–₹{m}</span>
          </div>
          <div class="pick"><span class="tier">Mid</span>...</div>
          <div class="pick"><span class="tier">Splurge</span>...</div>
        </div>
        <p style="font-size:13px; color:var(--muted); margin: var(--s-md) 0 0;">{practical aside — area to choose, what to avoid}</p>
      </div>
      <!-- 1 stay card per stop -->
    </div>
  </div>
</section>
```

For each stop: one budget, one mid, one splurge. Real hotel names. INR price bands. The aside paragraph is where you add practical knowledge — "Old Manali for cafés, Mall Road for bike rentals", etc.

## 8. Food

```html
<section id="food">
  <div class="wrap">
    <div class="section-head">
      <span class="eyebrow">What to eat</span>
      <h2>The food.</h2>
      <p class="lead">{regional context — what cuisines blend in this trip}</p>
    </div>

    <div class="food-grid">
      <div class="food">
        <div class="ph" style="background-image:url('...')"></div>
        <div class="body">
          <h4>{Dish}</h4>
          <div class="tag">{cuisine · region}</div>
          <p>{1-2 sentence description — what's in it, when to eat it, what to pair it with}</p>
        </div>
      </div>
      <!-- 6–8 dishes -->
    </div>

    <div class="callout" style="margin-top: var(--s-xl);">
      <b>Where to eat · concrete picks.</b><br />
      <b>{Town}:</b> {restaurant 1} ({what), {restaurant 2}, ...<br />
      <!-- restaurant recs per town -->
    </div>
  </div>
</section>
```

Food grid is 4-col desktop → 3-col tablet → 2-col → 1-col mobile. Each card: image, dish name, regional tag, 1–2 line description. The bottom callout has concrete restaurant names per town — this is the highest-leverage part for a real traveler.

## 9. Weather

```html
<section id="weather" style="background: var(--surface-soft);">
  <div class="wrap">
    <div class="section-head">
      <span class="eyebrow">Weather across the actual dates</span>
      <h2>{start date} → {end date} · day by day.</h2>
      <p class="lead">{climate context — rain shadow, pre-monsoon timing, why this window is good or bad}</p>
    </div>

    <div class="wx-grid">
      <div class="wx-cell" data-rain="dry">
        <div class="dow">Sat</div>
        <div class="date">30</div>
        <div class="emoji">☀️</div>
        <div class="temps">{day}° / <span class="lo">{night}°</span></div>
        <div class="rain">🌧️ {n}%</div>
        <div class="loc">{place}</div>
      </div>
      <!-- 8 cells -->
    </div>

    <p style="color: var(--muted); font-size: 12px; margin-top: var(--s-md);">{climate caveat — pass-day cold, river-crossing notes, etc.}</p>

    <div class="callout ok"><b>Why this window is the sweet spot.</b> <!-- 4–5 bullets --></div>
  </div>
</section>
```

`data-rain` values: `dry` (green left border), `mid` (blue), `wet` (red). Emojis convey weather at a glance (☀️ ⛅ 🌤️ 🌦️ ⛈️ ❄️).

## 10. Footer

```html
<footer>
  <div class="wrap">
    <p>Compiled for a {N-night} window: {start} → {end}, {year} · {start city} → 🏔️ → {end city}</p>
    <p style="margin-top: var(--s-sm); font-size: 12px;">All photos: <a href="https://commons.wikimedia.org" style="color:var(--muted);">Wikimedia Commons</a>, CC-licensed.</p>
    <p class="easter">"{pinned quote}" — {attribution} ✦</p>
    <p class="credit">{credit line — personal tone OR generic}</p>
  </div>
</footer>
```

For personal-tone pages, include named travelers / credit lines. For generic pages, drop the credit and use a simple "Built for trip planning, {year}." See `copy-and-tone.md` for both versions.

## Inline JS at end of body

```html
<script>
  // Active section highlight
  const links = document.querySelectorAll('.nav-tabs a');
  const sections = ['overview','itinerary','hidden','stays','food','weather'].map(id => document.getElementById(id));
  const setActive = (id) => {
    links.forEach(a => a.classList.toggle('active', a.getAttribute('href') === '#' + id));
  };
  const io = new IntersectionObserver((entries) => {
    entries.forEach(e => { if (e.isIntersecting) setActive(e.target.id); });
  }, { rootMargin: '-40% 0px -55% 0px' });
  sections.forEach(s => s && io.observe(s));

  // Image fallback for failed Wikimedia loads
  document.querySelectorAll('[style*="background-image:url"]').forEach(el => {
    const m = el.getAttribute('style').match(/url\(['"]?([^'")]+)['"]?\)/);
    if (!m) return;
    const img = new Image();
    img.onerror = () => el.classList.add('ph-fallback');
    img.src = m[1];
  });
</script>
```

The `.ph-fallback` CSS class shows a striped gray gradient so a 404'd image doesn't leave a broken-looking surface.
