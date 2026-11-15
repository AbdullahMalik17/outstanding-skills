# Three-Layer Token Architecture (`oklch()` High-Craft Standard)

Scalable, themeable design token architecture that eliminates flat boilerplate colors and enforces 4-tier tonal depth across Light and Dark modes.

---

## 1. Layer Overview

```
┌───────────────────────────────────────────────────────────┐
│  Layer 3: Component Tokens                                │  Scoped component bindings
│  --card-bg, --card-shadow, --button-bg, --input-border    │
├───────────────────────────────────────────────────────────┤
│  Layer 2: Semantic Tokens                                 │  Role & elevation aliases
│  --bg-canvas, --bg-surface-1, --text-primary, --border    │
├───────────────────────────────────────────────────────────┤
│  Layer 1: Primitive Tokens                                │  Raw oklch(), rem, & easing values
│  --ink-950, --alabaster-50, --space-4, --ease-spring      │
└───────────────────────────────────────────────────────────┘
```

| Layer | Responsibility | Rule |
| :--- | :--- | :--- |
| **1. Primitive** | Raw palette steps (`oklch`), spacing (`rem`), font families, easing curves | Never referenced directly in JSX/HTML components. |
| **2. Semantic** | Surface elevation (`canvas`, `surface-1`, `surface-2`, `glass`), text hierarchy, borders | Redefined inside `.dark` for effortless theme switching. |
| **3. Component** | Specific component contracts (`--card-*`, `--button-*`, `--nav-*`) | References Semantic tokens only. |

---

## 2. Why `oklch()` Instead of Raw Hex or Legacy `#2563EB` / `#111827`?

1. **Perceptual Uniformity**: In `oklch(L C H)`, Lightness (`L`) is perceptually accurate—stepping from `0.13` to `0.17` to `0.21` creates clean, predictable dark-mode surface elevation without muddy gray shifts.
2. **Rich Neutral Undertones**: Adding a tiny chroma (`0.004` to `0.014`) at hue `260` (obsidian slate) or `85` (warm alabaster) makes neutrals feel tailored rather than sterile `#000000` or `#808080`.
3. **Native Alpha Mixing**: `oklch(1 0 0 / 0.08)` creates crisp hairline specular borders that adapt automatically to whatever background sits underneath.

---

## 3. Complete Three-Layer Reference Implementation

```css
:root {
  /* ==========================================
   * LAYER 1: PRIMITIVE TOKENS
   * ========================================== */
  /* Obsidian Slate Neutrals */
  --ink-950: oklch(0.125 0.010 260);
  --ink-900: oklch(0.165 0.012 260);
  --ink-850: oklch(0.205 0.014 260);
  --ink-800: oklch(0.250 0.015 260);
  --ink-600: oklch(0.440 0.015 260);
  --ink-500: oklch(0.550 0.014 260);
  --ink-400: oklch(0.680 0.012 260);

  /* Warm Alabaster Light Surfaces */
  --paper-000: oklch(1.000 0.000 0);
  --paper-050: oklch(0.985 0.004 85);
  --paper-100: oklch(0.962 0.005 85);
  --paper-200: oklch(0.925 0.007 85);

  /* Intentional Accents */
  --accent-indigo-600: oklch(0.56 0.21 262);
  --accent-indigo-400: oklch(0.68 0.18 262);
  --accent-orange-500: oklch(0.66 0.21 38);
  --status-emerald: oklch(0.64 0.17 155);
  --status-amber: oklch(0.75 0.16 75);
  --status-crimson: oklch(0.58 0.22 27);

  /* Optical Typography Scale */
  --font-display: "Instrument Serif", "Plus Jakarta Sans", Georgia, serif;
  --font-sans: "Geist", "Inter", system-ui, -apple-system, sans-serif;
  --font-mono: "Geist Mono", "JetBrains Mono", monospace;

  --text-xs: 0.75rem;                             /* 12px */
  --text-sm: 0.875rem;                            /* 14px */
  --text-base: 0.9375rem;                         /* 15px */
  --text-lg: 1.125rem;                            /* 18px */
  --text-xl: 1.3125rem;                           /* 21px */
  --text-2xl: clamp(1.5rem, 2.2vw, 2rem);
  --text-4xl: clamp(2.25rem, 4vw, 3.5rem);
  --text-display: clamp(2.75rem, 5.5vw, 4.75rem);

  /* Motion */
  --ease-spring: cubic-bezier(0.22, 1, 0.36, 1);
  --ease-snappy: cubic-bezier(0.16, 1, 0.3, 1);

  /* ==========================================
   * LAYER 2: SEMANTIC TOKENS (Light Mode)
   * ========================================== */
  --bg-canvas: var(--paper-050);
  --bg-surface-1: var(--paper-000);
  --bg-surface-2: var(--paper-100);
  --bg-surface-3: var(--paper-200);
  --bg-glass: oklch(1 0 0 / 0.78);

  --text-primary: var(--ink-950);
  --text-secondary: var(--ink-600);
  --text-muted: var(--ink-500);

  --color-primary: var(--ink-950);
  --color-on-primary: var(--paper-050);
  --color-accent: var(--accent-indigo-600);

  --border-subtle: oklch(0.125 0.01 260 / 0.08);
  --border-strong: oklch(0.125 0.01 260 / 0.16);
  --focus-ring: oklch(0.56 0.21 262 / 0.35);

  /* ==========================================
   * LAYER 3: COMPONENT TOKENS
   * ========================================== */
  --card-bg: var(--bg-surface-1);
  --card-border: var(--border-subtle);
  --card-border-hover: var(--border-strong);
  --card-shadow: 0 1px 2px rgba(0, 0, 0, 0.03), 0 12px 32px -8px rgba(0, 0, 0, 0.06);

  --button-primary-bg: var(--color-primary);
  --button-primary-fg: var(--color-on-primary);
  --button-primary-shadow: 0 1px 2px rgba(0, 0, 0, 0.14), inset 0 1px 0 0 rgba(255, 255, 255, 0.2);
}

.dark {
  /* ==========================================
   * LAYER 2 & 3: DARK MODE OVERRIDES
   * ========================================== */
  --bg-canvas: var(--ink-950);
  --bg-surface-1: var(--ink-900);
  --bg-surface-2: var(--ink-850);
  --bg-surface-3: var(--ink-800);
  --bg-glass: oklch(0.165 0.012 260 / 0.72);

  --text-primary: var(--paper-050);
  --text-secondary: var(--ink-400);
  --text-muted: var(--ink-500);

  --color-primary: var(--paper-050);
  --color-on-primary: var(--ink-950);
  --color-accent: var(--accent-indigo-400);

  --border-subtle: oklch(1 0 0 / 0.075);
  --border-strong: oklch(1 0 0 / 0.14);
  --focus-ring: oklch(0.68 0.18 262 / 0.45);

  --card-shadow: inset 0 1px 0 0 rgba(255, 255, 255, 0.08), 0 16px 40px -12px rgba(0, 0, 0, 0.65);
}
```
