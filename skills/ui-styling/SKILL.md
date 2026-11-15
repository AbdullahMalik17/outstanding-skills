---
name: ui-styling
description: >-
  Build extraordinary, accessible user interfaces with shadcn/ui, Radix UI primitives,
  Tailwind CSS (v4 and v3), oklch() tonal surface tokens, asymmetric Bento grids, and
  high-craft micro-interactions. Use when styling web apps, creating landing pages or
  dashboards, configuring Tailwind or shadcn/ui themes, implementing dark mode, or
  upgrading generic UI components into Linear/Stripe/Vercel-caliber interfaces.
---

# UI Styling — High-Craft shadcn/ui, Tailwind CSS & Surface Architecture

Build unmistakable, production-grade interfaces with **shadcn/ui** (Radix UI primitives), **Tailwind CSS**, **4-tier `oklch()` tonal surfaces**, **optical typography**, and **asymmetric Bento compositions**.

---

## 1. Mandatory Pre-Flight Check: Detect Tailwind v4 vs. v3 First

Before editing CSS or Tailwind configs, inspect `package.json` and the main CSS file (`globals.css` / `index.css`):

| Signal | **Tailwind CSS v4** (`tailwindcss >= 4.0`) | **Tailwind CSS v3** (`tailwindcss ^3.x`) |
| :--- | :--- | :--- |
| **CSS Entrypoint** | `@import "tailwindcss";` | `@tailwind base; @tailwind components; @tailwind utilities;` |
| **Theme Configuration** | Inline `@theme inline { --color-*: ...; --font-*: ...; }` inside CSS | `tailwind.config.ts` / `tailwind.config.js` |
| **Dark Mode Directive** | `@custom-variant dark (&:is(.dark *));` | `darkMode: ["class"]` in `tailwind.config.ts` |
| **Plugin / Vite Setup** | `@tailwindcss/vite` or `@tailwindcss/postcss` | `postcss.config.js` with `tailwindcss: {}` |

> **CRITICAL RULE**: Never generate a `tailwind.config.js` file inside a Tailwind v4 project, and never put `@import "tailwindcss";` inside a Tailwind v3 project without upgrading packages.

---

## 2. High-Craft Token & Surface Setup (`globals.css`)

Avoid flat `bg-white dark:bg-gray-900` and harsh `border-gray-700`. Use a **4-Tier Tonal Surface System** with `1px` specular edge highlights and `oklch()` color tokens:

```css
/* Tailwind v4 High-Craft Theme Setup (globals.css) */
@import "tailwindcss";
@custom-variant dark (&:is(.dark *));

:root {
  /* 4-Tier Light Surfaces (Warm Alabaster & Crisp Paper) */
  --background: oklch(0.985 0.004 85);
  --surface-1: oklch(1 0 0);
  --surface-2: oklch(0.962 0.005 85);
  --surface-glass: oklch(1 0 0 / 0.78);

  --foreground: oklch(0.15 0.012 260);
  --muted: oklch(0.955 0.005 85);
  --muted-foreground: oklch(0.48 0.015 260);

  --card: oklch(1 0 0);
  --card-foreground: oklch(0.15 0.012 260);
  --popover: oklch(1 0 0);
  --popover-foreground: oklch(0.15 0.012 260);

  /* Brand & Accent — Intentional High-Craft Ink + Signal Accent */
  --primary: oklch(0.18 0.02 260);
  --primary-foreground: oklch(0.985 0.004 85);
  --accent: oklch(0.58 0.21 262);
  --accent-foreground: oklch(0.99 0 0);
  --destructive: oklch(0.58 0.22 27);

  /* Hairline Borders & Focus Ring */
  --border: oklch(0.15 0.012 260 / 0.08);
  --border-strong: oklch(0.15 0.012 260 / 0.15);
  --input: oklch(0.15 0.012 260 / 0.10);
  --ring: oklch(0.58 0.21 262 / 0.35);
  --radius: 0.75rem;
}

.dark {
  /* 4-Tier Dark Surfaces (Deep Obsidian → Elevated Slate) */
  --background: oklch(0.125 0.01 260);
  --surface-1: oklch(0.165 0.012 260);
  --surface-2: oklch(0.205 0.014 260);
  --surface-glass: oklch(0.15 0.012 260 / 0.72);

  --foreground: oklch(0.96 0.005 260);
  --muted: oklch(0.19 0.012 260);
  --muted-foreground: oklch(0.66 0.014 260);

  --card: oklch(0.165 0.012 260);
  --card-foreground: oklch(0.96 0.005 260);
  --popover: oklch(0.18 0.014 260);
  --popover-foreground: oklch(0.96 0.005 260);

  --primary: oklch(0.96 0.005 260);
  --primary-foreground: oklch(0.13 0.01 260);
  --accent: oklch(0.68 0.18 262);
  --accent-foreground: oklch(0.13 0.01 260);
  --destructive: oklch(0.64 0.21 25);

  /* Specular Luminance Borders */
  --border: oklch(1 0 0 / 0.075);
  --border-strong: oklch(1 0 0 / 0.14);
  --input: oklch(1 0 0 / 0.09);
  --ring: oklch(0.68 0.18 262 / 0.45);
}

@theme inline {
  --color-background: var(--background);
  --color-surface-1: var(--surface-1);
  --color-surface-2: var(--surface-2);
  --color-foreground: var(--foreground);
  --color-muted: var(--muted);
  --color-muted-foreground: var(--muted-foreground);
  --color-card: var(--card);
  --color-card-foreground: var(--card-foreground);
  --color-primary: var(--primary);
  --color-primary-foreground: var(--primary-foreground);
  --color-accent: var(--accent);
  --color-accent-foreground: var(--accent-foreground);
  --color-border: var(--border);
  --color-border-strong: var(--border-strong);
  --color-input: var(--input);
  --color-ring: var(--ring);
  --font-display: var(--font-display, "Instrument Serif", "Plus Jakarta Sans", sans-serif);
  --font-sans: var(--font-sans, "Geist", "Inter", system-ui, sans-serif);
  --font-mono: var(--font-mono, "Geist Mono", "JetBrains Mono", monospace);
}
```

---

## 3. Master-Craft Component Recipes (Use Instead of Generic Boilerplate)

### Recipe A: Asymmetric Bento Showcase with Specular Borders & Micro-UI Artifacts
Never output a generic `grid-cols-3` row of icon cards. Use an **Asymmetric 12-Column Bento Grid** with specular inset highlights and live interactive micro-UI previews inside the cards:

```tsx
export function BentoShowcase() {
  return (
    <section className="mx-auto max-w-[1280px] px-5 py-24 sm:px-8 lg:px-12">
      {/* Section Header with Optical Typography */}
      <div className="mb-14 max-w-2xl space-y-4">
        <div className="inline-flex items-center gap-2 rounded-full border border-border bg-surface-1 px-3 py-1 font-mono text-[11px] uppercase tracking-[0.09em] text-muted-foreground shadow-[inset_0_1px_0_0_rgba(255,255,255,0.06)]">
          <span className="h-1.5 w-1.5 rounded-full bg-emerald-500" />
          01 // System Telemetry
        </div>
        <h2 className="font-display text-3xl font-semibold tracking-[-0.03em] leading-[1.08] text-balance text-foreground sm:text-5xl">
          Sub-millisecond observability without the configuration tax.
        </h2>
        <p className="text-base leading-[1.65] text-pretty text-muted-foreground">
          Every trace, query, and edge invocation is indexed automatically into a unified columnar stream.
        </p>
      </div>

      {/* Asymmetric 12-Column Bento Grid */}
      <div className="grid grid-cols-1 gap-4 md:grid-cols-12 lg:gap-5">
        {/* Primary 7-Column Feature Card with Live Micro-UI */}
        <article className="group relative overflow-hidden rounded-2xl border border-border bg-surface-1 p-7 sm:p-8 md:col-span-7 shadow-[0_1px_2px_rgba(0,0,0,0.03),0_12px_32px_-8px_rgba(0,0,0,0.06)] dark:shadow-[inset_0_1px_0_0_rgba(255,255,255,0.08)] transition-colors duration-300 hover:border-border-strong">
          <div className="flex items-center justify-between">
            <span className="font-mono text-[11px] uppercase tracking-[0.08em] text-muted-foreground">
              Real-Time Stream
            </span>
            <span className="rounded-md border border-emerald-500/20 bg-emerald-500/10 px-2 py-0.5 font-mono text-xs tabular-nums text-emerald-600 dark:text-emerald-400">
              99.998% SLA
            </span>
          </div>
          <h3 className="mt-3 text-xl font-medium tracking-[-0.015em] text-foreground">
            Zero-cold-start edge routing across 310 regions
          </h3>
          <p className="mt-2 max-w-[54ch] text-sm leading-relaxed text-muted-foreground">
            Requests automatically fail over to the nearest healthy PoP within 12ms using deterministic anycast health probes.
          </p>

          {/* Embedded Micro-UI Artifact (Not a static icon!) */}
          <div className="mt-7 rounded-xl border border-border bg-surface-2/70 p-4 font-mono text-xs">
            <div className="flex items-center justify-between border-b border-border pb-2.5 text-[11px] text-muted-foreground">
              <span>REGION // ROUTE</span>
              <span>P99 LATENCY</span>
            </div>
            <div className="mt-2.5 space-y-2 tabular-nums">
              {[
                { region: "iad-01 · Ashburn", ms: "11.4ms", pct: "w-[88%]" },
                { region: "fra-02 · Frankfurt", ms: "14.2ms", pct: "w-[76%]" },
                { region: "hnd-01 · Tokyo", ms: "18.9ms", pct: "w-[64%]" },
              ].map((row) => (
                <div key={row.region} className="flex items-center justify-between gap-4">
                  <span className="truncate text-foreground/90">{row.region}</span>
                  <div className="flex items-center gap-3">
                    <div className="h-1.5 w-24 overflow-hidden rounded-full bg-border">
                      <div className={`h-full rounded-full bg-foreground/70 ${row.pct}`} />
                    </div>
                    <span className="w-14 text-right text-muted-foreground">{row.ms}</span>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </article>

        {/* Secondary 5-Column Metric & Command Card */}
        <article className="relative flex flex-col justify-between overflow-hidden rounded-2xl border border-border bg-surface-1 p-7 sm:p-8 md:col-span-5 shadow-[0_1px_2px_rgba(0,0,0,0.03),0_12px_32px_-8px_rgba(0,0,0,0.06)] dark:shadow-[inset_0_1px_0_0_rgba(255,255,255,0.08)] transition-colors duration-300 hover:border-border-strong">
          <div>
            <span className="font-mono text-[11px] uppercase tracking-[0.08em] text-muted-foreground">
              Query Throughput
            </span>
            <div className="mt-4 font-display text-5xl font-semibold tracking-[-0.04em] tabular-nums text-foreground sm:text-6xl">
              1.42M<span className="text-2xl font-normal text-muted-foreground">/sec</span>
            </div>
            <p className="mt-3 text-sm leading-relaxed text-muted-foreground">
              Sustained ingestion per cluster node with zero lock contention.
            </p>
          </div>

          <div className="mt-8 rounded-xl border border-border bg-background/80 p-3.5 font-mono text-xs text-muted-foreground">
            <div className="flex items-center justify-between">
              <span className="text-foreground">$ npx @acme/telemetry init</span>
              <kbd className="rounded border border-border bg-surface-2 px-1.5 py-0.5 text-[10px]">⌘C</kbd>
            </div>
          </div>
        </article>
      </div>
    </section>
  )
}
```

### Recipe B: Tactile Button & Input Primitives
- **Primary Button**: `h-10 px-4 rounded-lg bg-primary text-primary-foreground font-medium text-sm shadow-[0_1px_2px_rgba(0,0,0,0.12),inset_0_1px_0_0_rgba(255,255,255,0.18)] active:scale-[0.98] transition-all duration-150`
- **Secondary / Surface Button**: `h-10 px-4 rounded-lg border border-border bg-surface-1 text-foreground font-medium text-sm hover:bg-surface-2 hover:border-border-strong active:scale-[0.98] transition-all duration-150`

---

## 4. Utility Scripts & Reference Library

### Automation Scripts (Canonical Paths)
Run these scripts from any workspace using their canonical path:

```powershell
# Add shadcn/ui components with automatic dependency resolution
python "C:/Users/HP/.agents/skills/ui-styling/scripts/shadcn_add.py" button card dialog form table

# Generate a custom Tailwind v3 config (use ONLY for Tailwind v3 projects)
python "C:/Users/HP/.agents/skills/ui-styling/scripts/tailwind_config_gen.py" --colors brand:blue --fonts display:InstrumentSerif
```

### Deep-Dive Reference Files
Load only the reference matching your immediate task:
- [references/canvas-design-system.md](references/canvas-design-system.md) — **5 Concrete Aesthetic Archetypes, CSS Token Recipes, Surface Lighting & Anti-Slop Laws**
- [references/shadcn-components.md](references/shadcn-components.md) — Complete `shadcn/ui` component catalog & composition patterns
- [references/shadcn-theming.md](references/shadcn-theming.md) — Dark mode (`next-themes`), CSS variable architecture, and variant customization
- [references/shadcn-accessibility.md](references/shadcn-accessibility.md) — Radix UI ARIA patterns, focus traps, keyboard navigation, and form validation
- [references/tailwind-utilities.md](references/tailwind-utilities.md) — Layout, grid, spacing, and typography utilities
- [references/tailwind-responsive.md](references/tailwind-responsive.md) — Mobile-first breakpoints, container queries (`@container`), and fluid sizing
- [references/tailwind-customization.md](references/tailwind-customization.md) — Tailwind v4 `@theme` directives, custom variants, and layer composition
