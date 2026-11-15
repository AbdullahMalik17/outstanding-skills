# Create Strategic HTML Slides

## Overview

Create persuasive, brand-compliant HTML presentations using the 3-layer design token system (`assets/design-tokens.css`), Chart.js 4 data visualizations, Duarte Sparkline emotional rhythm, and BM25 contextual slide recommendations.

---

## Step 1: Query the Slide Intelligence Engine

Run the contextual slide search script to select the deck strategy, layout pattern, copywriting formula, and chart type:

```powershell
# 1. Search deck strategy and emotional arc
python "C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py" "<presentation topic or goal>"

# 2. Search copywriting formula (PAS, AIDA, FAB, BAB, etc.)
python "C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py" "<slide intent>" -d copy

# 3. Search Chart.js configuration for data slides
python "C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py" "<metric or comparison>" -d chart

# 4. Contextual slide recommendation by slide position (Duarte Sparkline)
python "C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py" "<slide topic>" --context --position 2 --total 10
```

---

## Step 2: Reference Knowledge Base

Load only the references needed for the deck:
- [layout-patterns.md](layout-patterns.md) — 25 spatial layouts (Bento, Split 60/40, Metric Hero, Timeline, Comparison Matrix)
- [html-template.md](html-template.md) — Keyboard/touch slide deck shell, progress bar, and responsive 16:9 viewport scaling
- [copywriting-formulas.md](copywriting-formulas.md) — Headline punch, 6-words-per-bullet rule, PAS/AIDA/SCQA structures
- [slide-strategies.md](slide-strategies.md) — Investor pitch, technical deep-dive, sales deck, and executive summary arcs

---

## Step 3: Craft & Token Compliance Rules

1. **Design Tokens First**: Every slide MUST use CSS custom properties (`var(--slide-bg)`, `var(--color-primary)`, `var(--typography-font-heading)`) — never scatter raw hex codes across inline styles.
2. **One Dominant Idea Per Slide**:
   - Maximum **1 headline + 3 supporting points** or **1 headline + 1 primary chart/diagram**.
   - Never stack a dense paragraph next to a multi-column table.
3. **Typography & Optical Sizing**:
   - Slide Headlines: `clamp(2.25rem, 4vw, 3.75rem)`, `letter-spacing: -0.03em`, `line-height: 1.08`, `text-wrap: balance`.
   - KPI / Metric Callouts: `clamp(3rem, 6vw, 5.5rem)`, `font-variant-numeric: tabular-nums`.
   - Eyebrow Labels: `0.75rem`, `text-transform: uppercase`, `letter-spacing: 0.1em`.
4. **Data Visualization**:
   - Use **Chart.js 4** (`https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js`) with explicit axis labels, units, and subtle gridlines (`rgba(255,255,255,0.06)` in dark mode).
5. **Interactive Navigation**:
   - Support `ArrowRight` / `ArrowLeft` / `Space` keyboard navigation, slide counter (`01 / 10`), and smooth `cubic-bezier(0.22, 1, 0.36, 1)` transitions.

---

## Step 4: Validate Before Delivery

Run the slide token validator against the generated HTML file:

```powershell
python "C:/Users/HP/.agents/skills/design-system/scripts/slide-token-validator.py" "<path-to-slides.html>"
```

Verify that:
- [ ] All slides fit strictly inside a `16:9` (`1920×1080` or `1280×720`) frame with zero vertical scrollbar overflow.
- [ ] Contrast ratio is `>= 4.5:1` for body copy and `>= 3:1` for large headlines and chart series.
- [ ] Keyboard navigation (`←` / `→`) and print/PDF export (`@media print`) work cleanly.
