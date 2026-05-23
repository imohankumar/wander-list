# Clarifying questions — AskUserQuestion templates

Before researching or building, lock down scope with AskUserQuestion. Don't ask more than 4 questions per call — group related questions together.

## Round 1 — mode + destinations + dates

```
Q1. "Single destination or compare multiple?"
  - "One destination deep-dive" → "Full page about a single trip"
  - "Compare 2–6 options" → "Side-by-side weigh of multiple destinations"

Q2. "Which destinations? (list them)"
  - Free-text or 3 destination options if you can infer
  - Important: ask for region/country if ambiguous (e.g., "Manali, HP" not just "Manali")

Q3. "When are the dates? (or how many nights)"
  - "Exact dates: <start> → <end>" → "I'll generate day-by-day weather + itinerary"
  - "I just know duration: N nights" → "I'll suggest a window; we can refine"
  - "Flexible / not yet decided" → "I'll show the best 7-day window for the region"

Q4. "Who's traveling + what's the budget per person?"
  - "2 people, ₹30–40k each" / "Solo, ₹50–80k" / "Family of 4, flexible"
```

If the user has already given you most of this in their initial message (which is common — people lead with "I'm planning a trip to X for the last week of May with my partner"), skip the questions you already have answers for and only ask what's missing.

## Round 2 — travel style + constraints

After you have the basics:

```
Q1. "How are you getting around once you're there?"
  - "Royal Enfield / bike rental" → for personal/adventurous trips
  - "Shared cab / public transport" → cheapest, often used in Ladakh
  - "Private SUV / Innova" → comfort, with a driver
  - "Flexible — recommend per leg" → I'll pick the best mode for each stop

Q2. "Anything I should treat as a hard constraint?"
  (multi-select)
  - "Must be back home by <date>"
  - "Avoid extreme altitude (>4,000m sleep)"
  - "Vegetarian food matters"
  - "Pre-monsoon rain is a concern"
  - "Group includes someone who can't ride"
  - "Cash-only stops worry me"

Q3. "Tone for the page?"
  - "Personal voice — inside jokes, named travelers, opinion in the copy"
  - "Generic — neutral 2nd-person, no inside jokes, polished for sharing"
  - "Default — somewhere in between"

Q4. "Where should I save the file?"
  - "~/Desktop/<trip-name>/" → most visible
  - "~/Documents/<trip-name>/" → organized
  - "Custom path: <…>" → user types it
  - **Never default to /tmp/** — macOS clears it
```

## Round 3 (only if compare mode) — pre-build sanity check

For compare-mode pages, do one more check before researching:

```
Q1. "Among these N destinations, are any obviously off the table that I should drop?"
  - List the N with one-line concerns ("Option 4 needs Shinku La open; risky in your dates")
  - Let user trim before I research them all

Q2. "What ranking labels feel right in the verdict section?"
  - "Top pick / Bold pick / Value pick / Cultural pick / Defer" (proven set)
  - "Best for me / Strong second / Save for later / Skip"
  - "I'll pick — just show me the analysis without verdicts"
```

## Sample question phrasing — full first round

This is the actual structure you'd pass to AskUserQuestion in round 1:

```javascript
questions: [
  {
    question: "Single destination deep-dive, or comparison across multiple?",
    header: "Mode",
    multiSelect: false,
    options: [
      { label: "Single deep-dive", description: "Full page about one trip — itinerary, gems, stays, food, weather." },
      { label: "Compare 2–6", description: "Side-by-side weigh of multiple destinations with matrix + verdict." }
    ]
  },
  {
    question: "Which destinations? (rough idea is fine — I'll clarify locations later)",
    header: "Destinations",
    multiSelect: false,
    options: [
      { label: "I'll write them in", description: "Free text — type your list" },
      { label: "I have a region in mind", description: "e.g., 'somewhere in HP', 'Ladakh', 'Northeast'" }
    ]
  },
  {
    question: "When?",
    header: "Dates",
    multiSelect: false,
    options: [
      { label: "Exact dates", description: "I'll pull day-by-day weather + plan around them" },
      { label: "Just N nights, window flexible", description: "I'll suggest the best window for the season" },
      { label: "Flexible / theoretical", description: "I'll use representative dates and we can adjust" }
    ]
  },
  {
    question: "Travelers + per-person budget?",
    header: "Group + ₹",
    multiSelect: false,
    options: [
      { label: "2 people, ₹30–40k", description: "Lean tier — homestays, bike or shared cab" },
      { label: "2 people, ₹50–80k", description: "Mid tier — better stays, private cab where useful" },
      { label: "Other / will type", description: "Free text" }
    ]
  }
]
```

## When to skip clarification

If the user has given you everything in their initial message, **skip straight to research**. Don't pepper them with confirmation questions. People who write a 200-word brief have already done their thinking and want execution.

Examples where you'd skip clarification:
- "Plan a 7-day Spiti trip for 2 in October, ₹40k each, bike rental"  → all info present
- "Build me a single page about Coorg, generic tone, save to Desktop"  → all info present
- "Compare Goa vs Pondicherry for a 4-day trip in December for 2 friends" → all info present

When to clarify:
- Vague mode ("plan a trip")
- Ambiguous destination ("hills" / "northeast" / "south")
- No dates and no rough window
- Mismatch between scope ambition and budget hint
