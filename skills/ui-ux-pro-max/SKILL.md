---
name: ui-ux-pro-max
description: >-
  Master UI/UX design intelligence and craft system for web, desktop, and mobile interfaces.
  Use whenever designing, building, styling, reviewing, or refactoring pages, landing pages,
  dashboards, components, design systems, typography, color palettes, dark mode, animations,
  charts, or accessibility. Provides a local BM25 design engine (79 styles, 192 product palettes,
  74 font pairings, 119 UX rules, 105 icons, 17 GSAP presets, 25 chart types, 22 stacks) plus
  strict anti-AI-slop craft laws for Linear/Stripe/Vercel/Awwwards-caliber interfaces.
---

# UI/UX Pro Max — Design Intelligence & High-Craft System

Produce extraordinary, unmistakable interfaces across **Web, Desktop, and Mobile** by combining deterministic design-system search with strict visual craft, optical typography, tonal surface architecture, and physics-based motion.

---

## 1. Mandatory Design Execution Spine

Do **not** jump straight into writing generic JSX/HTML/CSS. Follow this 4-step spine on every UI task:

### Step 1: Query the Local Design Intelligence Engine
Run the bundled Python search engine (standard library only, zero dependencies, works offline) to lock in a cohesive aesthetic direction, color palette, typography pairing, and motion tier:

```powershell
# 1. Generate a complete Design System with high aesthetic variance & motion choreography
python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "<product_type> <industry> <mood_keywords>" --design-system --variance 8 --motion 7 --density 5 -p "<Project Name>"

# 2. Persist the Design System to the workspace (Master + Page Overrides pattern)
python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "<query>" --design-system --variance 8 --motion 7 --persist -p "<Project Name>" --output-dir "<project-root>"
```

**Design Dials (`1–10`)**:
| Dial | Low (`1–3`) | Mid (`4–7`) | High (`8–10`) | Recommended |
| :--- | :--- | :--- | :--- | :--- |
| `--variance` | Centered / Minimal | Balanced / Modern | Bold / Asymmetric (Bento, Editorial, Brutalist) | **`7–9` for Web/Landing; `5–7` for Apps** |
| `--motion` | Subtle micro-states | Standard scroll/stagger | Choreographed GSAP / Spring physics | **`6–8`** |
| `--density` | Spacious (`24–96px` rhythm) | Standard (`16–64px` rhythm) | Dense / Data Console (`8–32px` rhythm) | **`2–4` Marketing; `7–9` Dashboards** |

### Step 2: Run Focused Domain & Stack Queries
Query one specific concern per call (`2–5` meaningful terms):

```powershell
# Focused domain search (product, style, color, typography, landing, chart, ux, gsap, react, web, icons, google-fonts)
python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "<2-5 keyword intent>" --domain <domain>

# Stack-specific implementation guidelines (react, nextjs, vue, svelte, astro, html-tailwind, shadcn, flutter, react-native, swiftui, etc.)
python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "<implementation topic>" --stack <stack>
```

### Step 3: Commit to an Aesthetic Archetype & Enforce the Anti-Slop Laws
Before writing code, explicitly select one of the **5 High-Craft Archetypes** in **Quick Reference §1** and verify zero violations of the **Anti-AI-Slop Ban List (§2)**.

### Step 4: Live Visual Verification Gate
After implementing the UI, render it in a live browser/preview (`1440×900` desktop + `390×844` mobile) when a dev server or browser tool is available. Inspect visual hierarchy, text contrast, overflow, and interactive states before concluding.

---

## 2. Quick Reference (§1–§9) — High-Craft Design Laws

### §1. The 5 High-Craft Aesthetic Archetypes
Never build an "average" default interface. Commit to a clear aesthetic posture:
1. **Linear / Raycast Dark Precision**:
   - **Canvas**: Deep obsidian (`#08090A` / `oklch(0.13 0.01 260)`), elevated surfaces (`#101214`, `#16191D`), translucent glass headers (`backdrop-blur-xl bg-black/50`).
   - **Borders**: Hairline `1px` luminance (`border-white/[0.07]`) + top-edge specular inset (`shadow-[inset_0_1px_0_0_rgba(255,255,255,0.09)]`).
   - **Accents**: Restrained radial ambient glow (`radial-gradient(600px circle at 50% 0%, rgba(120,119,198,0.12), transparent 70%)`).
2. **Swiss Editorial & Typographic Authority (Stripe / Monograph)**:
   - **Canvas**: Warm Alabaster (`#FAF9F6` / `#F6F5F1`) with crisp ink (`#111110`) and exposed `1px` architectural grid hairlines (`divide-x divide-y divide-stone-900/10`) with `+` crosshair markers at intersections.
   - **Typography**: High-contrast editorial serif display (`Instrument Serif`, `Newsreader`, `Playfair Display`) paired with technical grotesque sans (`Geist`, `Plus Jakarta Sans`) and `JetBrains Mono` metadata.
3. **Warm Tactile Studio (Craft / Teenage Engineering / Notion)**:
   - **Canvas**: Paper/stone tones (`#F4F2EE`, `#EAE6DF`), subtle SVG film grain (`opacity-[0.02]`), physical keycap buttons with bottom bezel shadows (`shadow-[0_2px_0_0_rgba(0,0,0,0.15),inset_0_1px_0_0_rgba(255,255,255,0.8)]`).
   - **Accents**: International Orange (`#FF4F00`), Forest Ink (`#1B3B2B`), or Ochre (`#D97706`).
4. **Kinetic Neo-Brutalist & High-Contrast Technical**:
   - **Canvas**: Stark high-contrast surfaces with `1.5px–2px` solid structural borders, hard offset shadows (`shadow-[4px_4px_0_0_currentColor]`), oversized display numerals (`clamp(3.5rem,8vw,7rem)`), and monospace coordinate labels (`[01 // ARCHITECTURE]`).
5. **Atmospheric Spatial Glass (VisionOS / Modern AI Native)**:
   - **Canvas**: Multi-layered depth with adaptive frosted surfaces (`backdrop-blur-2xl bg-white/[0.04]`), directional gradient borders (`1px` mask-composite border gradient), and fluid spring-driven layout transitions.

---

### §2. Hard "Anti-AI-Slop" Ban List (CRITICAL)
If your code contains **2 or more** of the following patterns, **stop and redesign immediately**:
- ❌ **Forbidden Generic Gradients**: Never use `bg-gradient-to-r from-purple-500 to-indigo-600` or `from-blue-500 to-cyan-400` on buttons, cards, or hero text.
- ❌ **Forbidden 3-Equal-Icon-Card Row**: Never build a `grid-cols-3` section where 3 identical cards each have a Lucide icon inside a colored `rounded-lg bg-primary/10 p-3` circle followed by a bold title and 2 lines of grey text.
  - ✅ **Instead**: Use an **Asymmetric Bento Grid** (`col-span-12 lg:col-span-7` + `lg:col-span-5`) where each card contains a **miniature interactive UI artifact** (a live command bar mockup, a miniature code/terminal diff, a real sparkline/metric ticker, or a layered notification stack).
- ❌ **Forbidden Muddy Dark Mode**: Never use flat `bg-gray-900` with `bg-gray-800` cards and `border-gray-700`.
  - ✅ **Instead**: Use 4-tier tonal luminance (`#090A0C` → `#111317` → `#181B20` → `#20242B`) with `border-white/[0.07]`.
- ❌ **Forbidden Rubbery Card Hover**: Never put `hover:scale-105` or `hover:shadow-2xl` on feature cards.
  - ✅ **Instead**: Use border luminance elevation (`hover:border-white/15` or `hover:border-foreground/20`), subtle background shift (`hover:bg-white/[0.03]`), or internal element translation (`group-hover:translate-x-0.5`).
- ❌ **Forbidden Single-Font Monotony**: Never render an entire landing page or dashboard in default `Inter` or `Arial` with uniform `font-bold` headings.
- ❌ **Forbidden Emojis as UI Icons**: Never use 🚀, ⚡, 🔒, 🎨 as feature icons, navigation markers, or status badges. Always use crisp SVG icons (`@phosphor-icons/react` or `lucide-react` at consistent `1.5px` or `1.75px` stroke width).

---

### §3. Performance, Rendering & Perceived Speed
- **Main-Thread Budget**: Animate only `transform` (`translate3d`, `scale`) and `opacity`. Never animate `top`, `left`, `width`, `height`, or `backdrop-filter` blur radius.
- **Zero Layout Shift (CLS = 0)**: Reserve explicit aspect ratios (`aspect-[16/10]`, `min-h-[320px]`), preload display fonts, and use skeleton shimmer placeholders matching exact content geometry.
- **Virtualized Lists & Debounce**: Virtualize tables/feeds exceeding 50 rows; debounce search/filter inputs (`150–250ms`) while showing immediate optimistic input state.

---

### §4. Optical Typography & Scannable Hierarchy
Always define a **3-Role Font System** in CSS variables:
- `--font-display`: Expressive authority (`Instrument Serif`, `Cabinet Grotesk`, `Clash Display`, `Fraunces`, `Geist`, or `Plus Jakarta Sans`).
- `--font-sans`: High-legibility UI workhorse (`Geist`, `Inter`, `Plus Jakarta Sans`, `DM Sans`).
- `--font-mono`: Precision data, badges, code, and timestamps (`Geist Mono`, `JetBrains Mono`, `Fira Code`).

| Text Role | Fluid Size & Line Height | Optical Tracking & Modifiers |
| :--- | :--- | :--- |
| **Hero Display (`h1`)** | `clamp(2.5rem, 5vw + 1rem, 4.75rem)` · `leading-[1.04]` | `tracking-[-0.035em] text-balance font-semibold` |
| **Section Title (`h2`)** | `clamp(1.75rem, 3vw + 0.5rem, 3rem)` · `leading-[1.1]` | `tracking-[-0.025em] text-balance font-semibold` |
| **Card / Feature Title (`h3`)** | `1.125rem–1.35rem` · `leading-[1.3]` | `tracking-[-0.015em] font-medium` |
| **Body Copy** | `0.9375rem–1.0625rem` (`15–17px`) · `leading-[1.65]` | `max-w-[65ch] text-pretty text-muted-foreground` |
| **Eyebrow / Section Index** | `0.6875rem–0.75rem` (`11–12px`) · `leading-none` | `uppercase tracking-[0.09em] font-mono font-medium` |
| **KPI / Numeric Data** | Any size | **Mandatory** `tabular-nums` (`font-variant-numeric: tabular-nums`) |

---

### §5. Spatial Architecture, Grids & Responsive Rhythm
- **Container & Max-Width Discipline**:
  - Marketing / Editorial: `max-w-[1280px]` or `max-w-[1360px]` centered with `px-5 sm:px-8 lg:px-12`.
  - App / Dashboard Workspace: Fluid full-bleed shell with fixed/collapsible sidebar (`240px–260px`) and scrollable content pane (`max-w-[1600px]`).
- **Asymmetric Bento Proportions**:
  - Use a 12-column CSS Grid (`grid-cols-1 md:grid-cols-12 gap-4 lg:gap-5`):
    - Row 1: `md:col-span-7` (Primary interactive showcase) + `md:col-span-5` (Secondary metric/workflow card).
    - Row 2: `md:col-span-4` + `md:col-span-4` + `md:col-span-4` OR `md:col-span-5` + `md:col-span-7`.
- **4/8px Spacing Rhythm**:
  - Internal card padding: `p-6 sm:p-8` (never cramped `p-3` on feature cards).
  - Section vertical cadence: `py-20 lg:py-32` for landing pages; `py-6 lg:py-8` for dense app views.

---

### §6. Color Architecture, Tonal Surfaces & Dark Mode Parity
Never invert colors mechanically for dark mode. Build **4 distinct surface elevation tiers**:

```css
:root {
  /* Light Mode — Warm Alabaster & Crisp Ink */
  --bg-canvas: oklch(0.985 0.004 85);       /* #FAF9F6 */
  --bg-surface-1: oklch(1 0 0);             /* #FFFFFF */
  --bg-surface-2: oklch(0.965 0.005 85);    /* #F3F2EE */
  --bg-glass: oklch(1 0 0 / 0.78);
  --text-primary: oklch(0.16 0.01 260);     /* #0E1015 */
  --text-secondary: oklch(0.42 0.015 260);  /* #4A5060 */
  --text-muted: oklch(0.56 0.015 260);      /* #717888 */
  --border-subtle: oklch(0.16 0.01 260 / 0.08);
  --border-strong: oklch(0.16 0.01 260 / 0.16);
  --shadow-ambient: 0 1px 2px rgba(0,0,0,0.03), 0 8px 24px -4px rgba(0,0,0,0.05);
}

.dark {
  /* Dark Mode — Deep Obsidian & Specular Luminance */
  --bg-canvas: oklch(0.13 0.01 260);        /* #08090C */
  --bg-surface-1: oklch(0.17 0.012 260);    /* #101217 */
  --bg-surface-2: oklch(0.21 0.014 260);    /* #171A21 */
  --bg-glass: oklch(0.15 0.012 260 / 0.72);
  --text-primary: oklch(0.96 0.005 260);    /* #F3F4F6 */
  --text-secondary: oklch(0.74 0.012 260);  /* #A6ADBB */
  --text-muted: oklch(0.55 0.012 260);      /* #6E7687 */
  --border-subtle: oklch(1 0 0 / 0.07);
  --border-strong: oklch(1 0 0 / 0.14);
  --shadow-ambient: inset 0 1px 0 0 rgba(255,255,255,0.08), 0 12px 32px -8px rgba(0,0,0,0.6);
}
```
- **WCAG Contrast**: Normal body text `>= 4.5:1` in both modes; large headlines & meaningful icons/borders `>= 3:1`.

---

### §7. Motion Physics & Micro-Interactions
- **Easing Curves**:
  - **Spring Out (Entrances, Modals, Drawers)**: `cubic-bezier(0.22, 1, 0.36, 1)` (`duration-300` to `duration-500`).
  - **Snappy Micro-State (Buttons, Toggles, Tabs)**: `cubic-bezier(0.16, 1, 0.3, 1)` (`duration-150`).
  - **Exit**: Always 25% faster than entrance (`duration-150 ease-in`).
- **Tactile Press**: Interactive buttons use `active:scale-[0.98] transition-transform duration-100`.
- **Staggered Choreography**: Stagger hero elements (`badge` → `0ms`, `h1` → `60ms`, `subhead` → `120ms`, `CTA` → `180ms`, `preview artifact` → `260ms`).
- **Reduced Motion**: Always respect `@media (prefers-reduced-motion: reduce)` (`motion-reduce:transition-none motion-reduce:animate-none`).

---

### §8. Form UX, Empty States & Feedback Loops
- **Forms**: Visible `<label>` above every input (never placeholder-only labels), inline validation on blur (not on first keystroke), clear error message linked via `aria-describedby`, and `min-h-[40px]` (`44px` on touch devices) input height.
- **Multi-Error Submit**: Retain user input, highlight invalid fields, and focus an error summary banner at the top of long forms.
- **Rich Empty & Loading States**: Never render raw `"No data"` text. Render a custom SVG/wireframe illustration, a 1-sentence explanation, and a primary action button (`+ Create first...`).

---

### §9. Navigation Hierarchy & Mobile/App Ergonomics
- **Web Navigation**: Sticky top header (`h-14` or `h-16`) with `backdrop-blur-md`, max 5 top-level links, keyboard shortcut hints (`⌘K`), and a single high-contrast primary CTA.
- **Mobile & Native App Rules** (*when building iOS / Android / React Native / Flutter / Mobile Web*):
  - **Touch Targets**: Minimum `44×44pt` (iOS) / `48×48dp` (Android); expand hit area with padding when visual icon is `20–24px`.
  - **Safe Areas**: Respect `env(safe-area-inset-top)` and `env(safe-area-inset-bottom)` on fixed headers, bottom tab bars, and sticky CTAs.
  - **Bottom Nav**: Maximum 4–5 destinations; never bury core actions in a hamburger menu on mobile apps.

---

## 3. Search Engine Reference (`scripts/search.py`)

### Available Domains (`--domain <name>`)
| Domain | What It Searches | Example Command |
| :--- | :--- | :--- |
| `product` | 192 product types, palettes & reasoning rules | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "saas analytics" --domain product` |
| `style` | 79 UI styles (Bento, Swiss, Glass, Brutalism, etc.) | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "minimalism dark" --domain style` |
| `color` | Curated light/dark palettes with WCAG checks | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "fintech dark" --domain color` |
| `typography` | 74 Google Font pairings with CSS imports | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "editorial serif" --domain typography` |
| `landing` | Hero structures, conversion flows, social proof | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "hero bento" --domain landing` |
| `chart` | 25 data visualization & chart recommendations | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "cohort retention" --domain chart` |
| `ux` | 119 WCAG, interaction, and layout rules | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "keyboard focus modal" --domain ux` |
| `gsap` | 17 GSAP animation skeletons by intensity tier | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "scroll reveal stagger" --domain gsap` |
| `react` | React / Next.js rendering & bundle performance | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "rerender memo list" --domain react` |
| `web` | Native/mobile app interface guidelines | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "touch safe-areas" --domain web` |
| `icons` | 105 Phosphor / Lucide icon mappings | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "navigation analytics" --domain icons` |
| `google-fonts` | 1,500+ Google Fonts metadata & licenses | `python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "variable monospace" --domain google-fonts` |

### Available Stacks (`--stack <name>`)
`react`, `nextjs`, `vue`, `svelte`, `astro`, `html-tailwind`, `shadcn`, `nuxtjs`, `nuxt-ui`, `angular`, `threejs`, `laravel`, `flutter`, `react-native`, `swiftui`, `jetpack-compose`, `javafx`, `wpf`, `winui`, `avalonia`, `uno`, `uwp`

---

## 4. Unified Pre-Delivery Verification Gate

Before delivering any UI code, verify every item below:

- [ ] **Aesthetic Direction**: Ran `search.py --design-system` and committed to a clear archetype (not default boilerplate).
- [ ] **Zero AI Slop**: No purple-to-cyan gradients, no uniform 3-icon-circle cards, no emojis used as UI icons, no `hover:scale-105` card bounce.
- [ ] **Typography**: Distinct Display + Sans + Mono hierarchy; `tracking-[-0.03em]` on display headings; `tabular-nums` on all numbers/metrics.
- [ ] **Tonal Depth**: 4-tier surface hierarchy (`canvas` → `surface-1` → `surface-2` → `glass`) with `1px` specular or hairline borders (`border-white/[0.07]` dark / `border-black/[0.08]` light).
- [ ] **Interactive Proof**: Feature cards and hero sections include realistic miniature UI artifacts, data visualizations, or interactive states rather than empty placeholder boxes.
- [ ] **Responsiveness & Accessibility**: Clean layout at `375px` mobile and `1440px` desktop; WCAG `>= 4.5:1` text contrast; visible `:focus-visible` rings; `aria-hidden="true"` on decorative icons; `prefers-reduced-motion` respected.
