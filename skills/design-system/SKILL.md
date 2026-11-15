---
name: design-system
description: >-
  Architect 3-layer design token systems (Primitive -> Semantic -> Component) using oklch()
  tonal surfaces, optical typography scales, motion tokens, and strategic Chart.js HTML
  presentations. Use when creating or auditing design tokens, CSS variable systems,
  theme architectures (light/dark mode), component state specs, or brand-compliant slide decks.
---

# Design System — 3-Layer Token Architecture & Strategic Slide Engine

Build scalable, theme-aware design systems using a **Three-Layer Token Architecture** (`Primitive → Semantic → Component`) with `oklch()` tonal depth, optical typography, and a **BM25 Contextual Slide Decision Engine**.

---

## 1. Three-Layer Token Architecture (`oklch()` High-Craft Standard)

Never hardcode raw hex values in components, and never use flat 1-surface dark mode. Separate tokens into three strict layers:

```
Layer 1: Primitive Tokens (Raw oklch/rem scales — no semantic meaning)
         ↓
Layer 2: Semantic Tokens (4-tier surface hierarchy, text roles, hairline borders)
         ↓
Layer 3: Component Tokens (Card, Button, Input, Badge, Modal surface/border/shadow bindings)
```

### Production CSS Token Template (`design-tokens.css`)

```css
:root {
  /* === LAYER 1: PRIMITIVES === */
  --ink-950: oklch(0.125 0.01 260);
  --ink-900: oklch(0.165 0.012 260);
  --ink-850: oklch(0.205 0.014 260);
  --ink-700: oklch(0.35 0.015 260);
  --ink-500: oklch(0.55 0.015 260);
  --ink-300: oklch(0.76 0.01 260);
  --alabaster-50: oklch(0.985 0.004 85);
  --alabaster-100: oklch(0.962 0.005 85);
  --pure-white: oklch(1 0 0);
  --signal-indigo: oklch(0.58 0.21 262);
  --signal-indigo-bright: oklch(0.68 0.18 262);
  --signal-emerald: oklch(0.65 0.17 155);
  --signal-amber: oklch(0.75 0.16 75);
  --signal-crimson: oklch(0.58 0.22 27);

  /* Spacing & Rhythm (4px base grid) */
  --space-1: 0.25rem;   /* 4px */
  --space-2: 0.5rem;    /* 8px */
  --space-3: 0.75rem;   /* 12px */
  --space-4: 1rem;      /* 16px */
  --space-6: 1.5rem;    /* 24px */
  --space-8: 2rem;      /* 32px */
  --space-12: 3rem;     /* 48px */
  --space-16: 4rem;     /* 64px */

  /* Motion Physics */
  --ease-spring: cubic-bezier(0.22, 1, 0.36, 1);
  --ease-snappy: cubic-bezier(0.16, 1, 0.3, 1);
  --duration-fast: 150ms;
  --duration-normal: 280ms;

  /* === LAYER 2: SEMANTIC TOKENS (Light Mode) === */
  --bg-canvas: var(--alabaster-50);
  --bg-surface-1: var(--pure-white);
  --bg-surface-2: var(--alabaster-100);
  --bg-glass: oklch(1 0 0 / 0.78);
  --text-primary: var(--ink-950);
  --text-secondary: var(--ink-700);
  --text-muted: var(--ink-500);
  --color-primary: var(--ink-950);
  --color-accent: var(--signal-indigo);
  --border-subtle: oklch(0.125 0.01 260 / 0.08);
  --border-strong: oklch(0.125 0.01 260 / 0.16);

  /* === LAYER 3: COMPONENT TOKENS === */
  --card-bg: var(--bg-surface-1);
  --card-border: var(--border-subtle);
  --card-radius: 1rem;
  --card-padding: var(--space-6);
  --card-shadow: 0 1px 2px rgba(0, 0, 0, 0.03), 0 12px 32px -8px rgba(0, 0, 0, 0.06);
}

.dark {
  /* === LAYER 2: SEMANTIC TOKENS (Dark Mode — Specular Depth) === */
  --bg-canvas: var(--ink-950);
  --bg-surface-1: var(--ink-900);
  --bg-surface-2: var(--ink-850);
  --bg-glass: oklch(0.165 0.012 260 / 0.72);
  --text-primary: var(--alabaster-50);
  --text-secondary: var(--ink-300);
  --text-muted: var(--ink-500);
  --color-primary: var(--alabaster-50);
  --color-accent: var(--signal-indigo-bright);
  --border-subtle: oklch(1 0 0 / 0.075);
  --border-strong: oklch(1 0 0 / 0.14);
  --card-shadow: inset 0 1px 0 0 rgba(255, 255, 255, 0.08), 0 16px 40px -12px rgba(0, 0, 0, 0.6);
}
```

---

## 2. Token Generation & Validation Scripts (Canonical Paths)

Run these scripts from any project workspace using their canonical path:

```powershell
# 1. Generate CSS custom properties from a JSON token file
node "C:/Users/HP/.agents/skills/design-system/scripts/generate-tokens.cjs" --config tokens.json -o tokens.css

# 2. Audit source code for hardcoded hex colors / spacing violations
node "C:/Users/HP/.agents/skills/design-system/scripts/validate-tokens.cjs" --dir src/

# 3. Embed design tokens directly into standalone HTML artifacts
node "C:/Users/HP/.agents/skills/design-system/scripts/embed-tokens.cjs"
```

**Starter Template**: [templates/design-tokens-starter.json](templates/design-tokens-starter.json)

---

## 3. Strategic Slide System (Duarte Sparkline + BM25 Search)

Generate persuasive, token-compliant HTML presentations using the bundled slide intelligence scripts:

```powershell
# 1. Search deck structure & emotional arc (15 strategies in data/slide-strategies.csv)
python "C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py" "investor pitch"

# 2. Domain-specific search (copy | chart | layout | strategy | typography | color)
python "C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py" "problem agitation" -d copy
python "C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py" "revenue growth" -d chart

# 3. Contextual recommendation by slide position (Duarte Sparkline alternation)
python "C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py" "solution reveal" --context --position 3 --total 10

# 4. Validate generated HTML slide deck for token compliance
python "C:/Users/HP/.agents/skills/design-system/scripts/slide-token-validator.py" "<slides.html>"
python "C:/Users/HP/.agents/skills/design-system/scripts/html-token-validator.py" "<slides.html>"
```

### Mandatory Slide Craft Rules
1. **Token Exclusive**: Import `assets/design-tokens.css` (or embed `:root` tokens) and style every element via `var(--*)` custom properties.
2. **Chart.js 4 Visualizations**: Use Chart.js (`chart.umd.min.js`) for data slides—never fake bar charts with plain CSS divs.
3. **Duarte Sparkline Alternation**: Alternate between *"What Is"* (current friction/problem) and *"What Could Be"* (future state/proof), placing pattern-break slides at the `1/3` and `2/3` deck positions.

---

## 4. Reference Library

- [references/token-architecture.md](references/token-architecture.md) — 3-layer `oklch()` token hierarchy & dark mode elevation rules
- [references/primitive-tokens.md](references/primitive-tokens.md) — Color scales, fluid `clamp()` typography, and 4/8px spacing scales
- [references/semantic-tokens.md](references/semantic-tokens.md) — Purpose-driven surface, text, border, and status mappings
- [references/component-tokens.md](references/component-tokens.md) — Scoped component variables (`--button-*`, `--card-*`, `--input-*`)
- [references/component-specs.md](references/component-specs.md) — Interactive state matrices (Default, Hover, Active, Focus-Visible, Disabled)
- [references/states-and-variants.md](references/states-and-variants.md) — Focus rings, loading skeletons, and tactile micro-states
- [references/tailwind-integration.md](references/tailwind-integration.md) — Mapping CSS custom properties to Tailwind v4 (`@theme`) and v3 (`tailwind.config.ts`)
