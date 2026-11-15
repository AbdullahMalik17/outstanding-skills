# High-Craft Visual Direction & Surface Playbook

Concrete CSS recipes, spatial composition laws, and visual archetypes for transforming standard web and app interfaces into **Linear, Stripe, Vercel, Raycast, and Awwwards-caliber** experiences.

---

## 1. The 5 Concrete Visual Archetypes (Pick One Per Project)

Never blend conflicting styles blindly. Select the archetype that fits the product domain and apply its exact token & layout rules:

### Archetype 1: Linear / Raycast Dark Precision (Developer Tools, AI, SaaS, Infra)
- **Surface Hierarchy**:
  - Canvas: `#08090B` (`oklch(0.13 0.01 260)`)
  - Card Surface: `#101216` (`oklch(0.17 0.012 260)`)
  - Interactive / Hover Surface: `#161920` (`oklch(0.21 0.014 260)`)
- **Lighting & Borders**:
  - Hairline `1px` border: `border: 1px solid rgba(255, 255, 255, 0.075);`
  - Top-edge specular highlight: `box-shadow: inset 0 1px 0 0 rgba(255, 255, 255, 0.09), 0 16px 40px -12px rgba(0, 0, 0, 0.65);`
  - Top radial spotlight: `background-image: radial-gradient(700px circle at 50% 0px, rgba(120, 119, 198, 0.11), transparent 70%);`
- **Typography**: `Geist` or `Inter` (`tracking-[-0.03em]` on headings) + `Geist Mono` for metadata, status pills, and keyboard shortcuts (`⌘K`).

### Archetype 2: Swiss Editorial & Architectural Grid (Fintech, Enterprise, Research, Publishing)
- **Surface Hierarchy**:
  - Canvas: Warm Alabaster `#FAF9F5`
  - Elevated Card: Crisp White `#FFFFFF`
  - Secondary Well: Warm Stone `#F2EFE9`
- **Structural Grid Hairlines**:
  - Expose visible `1px` structural grid dividers (`border-stone-900/10`) across full-bleed sections, placing `7px × 7px` `+` crosshair markers at major grid intersections.
- **Typography**:
  - Display: High-contrast serif (`Instrument Serif`, `Newsreader`, `Fraunces`) at `clamp(2.75rem, 5.5vw, 5rem)`, `line-height: 1.02`, `letter-spacing: -0.03em`.
  - Body: `Plus Jakarta Sans` or `DM Sans`.
  - Index Labels: `[01 / CAPABILITIES]` in `JetBrains Mono` at `11px uppercase tracking-[0.1em]`.

### Archetype 3: Warm Tactile Studio (Creative Tools, Productivity, E-Commerce, Consumer Apps)
- **Surface Hierarchy**:
  - Canvas: Soft Putty `#F4F1EA`
  - Card Surface: `#FDFBF7` with subtle tactile bevels
- **Physical Keycap Buttons**:
  ```css
  .btn-tactile {
    background: #181715;
    color: #FAF8F5;
    border-radius: 10px;
    box-shadow:
      0 2px 0 0 #000000,
      0 4px 10px rgba(0, 0, 0, 0.16),
      inset 0 1px 0 0 rgba(255, 255, 255, 0.22);
    transition: transform 100ms cubic-bezier(0.16, 1, 0.3, 1), box-shadow 100ms ease;
  }
  .btn-tactile:active {
    transform: translateY(1.5px);
    box-shadow:
      0 0.5px 0 0 #000000,
      inset 0 1px 0 0 rgba(255, 255, 255, 0.15);
  }
  ```

### Archetype 4: Kinetic Neo-Brutalist (Web3, Design Agencies, Events, Youth/Gaming)
- **Borders & Shadows**: `1.5px` or `2px` solid ink borders (`border-zinc-950 dark:border-zinc-100`) paired with hard zero-blur offset shadows (`shadow-[4px_4px_0_0_#09090B]`).
- **Color**: High-voltage signal accents (Acid Lime `#CCF381`, Signal Orange `#FF4F00`, Cobalt `#2541B2`) used strictly on 10–15% of the viewport against stark monochrome surfaces.

### Archetype 5: Atmospheric Glass & Spatial UI (AI Assistants, Media, Next-Gen OS)
- **Translucent Layers**:
  ```css
  .surface-spatial {
    background: linear-gradient(180deg, rgba(255, 255, 255, 0.07) 0%, rgba(255, 255, 255, 0.025) 100%);
    backdrop-filter: blur(24px) saturate(160%);
    border: 1px solid rgba(255, 255, 255, 0.1);
    box-shadow: inset 0 1px 0 0 rgba(255, 255, 255, 0.15), 0 20px 50px rgba(0, 0, 0, 0.5);
  }
  ```

---

## 2. Subtle SVG Film Grain Overlay (Eliminates Flat Digital Banding)

Add a non-interactive SVG noise overlay at `1.5%–2.5%` opacity when building atmospheric dark or warm studio interfaces:

```tsx
export function GrainOverlay() {
  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-50 opacity-[0.018] dark:opacity-[0.024]"
      style={{
        backgroundImage: `url("data:image/svg+xml,%3Csvg viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.8' numOctaves='3' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E")`,
      }}
    />
  )
}
```

---

## 3. Spatial Composition & Visual Hierarchy Laws

1. **The Squint Test**:
   - Blur your eyes at the screen: there must be **1 unmistakable focal point** per viewport (e.g., the Hero headline + interactive product preview, or the primary KPI chart), **1 secondary cluster**, and quiet negative space around them.
2. **Never Use Empty Icon Circles as Feature Proof**:
   - Replace static icons inside feature cards with **miniature interactive UI components**:
     - A live status timeline with pulsing emerald dot (`animate-ping`)
     - A miniature command palette (`⌘K`) with keyboard-highlighted rows
     - A compact sparkline or bar-distribution meter with `tabular-nums`
     - A realistic code/JSON snippet with syntax-tinted tokens
3. **Strict Numeric & Table Alignment**:
   - Every table column containing numbers, prices, latencies, or percentages MUST be right-aligned (`text-right`) and use `tabular-nums`.
4. **Hairline Divider Discipline**:
   - Never stack thick borders inside already-bordered cards. Use spacing (`space-y-4`) or ultra-subtle dividers (`border-border/50`) inside cards.
