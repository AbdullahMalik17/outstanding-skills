---
name: design
description: >-
  Unified creative design hub: logo generation (55 styles, 30 palettes, 25 industries),
  Corporate Identity Program mockups (50 CIP deliverables), SVG icon generation (15 styles),
  banner design (22 styles), social media visuals, and strategic HTML presentations.
  Use when designing logos, creating brand deliverables/mockups, generating SVG icon sets,
  designing social/ad banners, or orchestrating full brand packages.
---

# Design — Unified Creative & Brand Production Hub

End-to-end visual production skill covering **Logo Design**, **Corporate Identity Program (CIP) Mockups**, **SVG Icon Sets**, **Banners**, **Social Media Graphics**, and **Presentations**.

---

## 1. Sub-Skill Routing Matrix

| Creative Task | Target Module / Skill | Primary Script or Reference |
| :--- | :--- | :--- |
| **UI/UX Design System, Layout & Craft** | `ui-ux-pro-max` + `ui-styling` | `C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py` |
| **Brand Voice, Identity & Asset Audit** | `brand` | `C:/Users/HP/.agents/skills/brand/scripts/inject-brand-context.cjs` |
| **3-Layer CSS Tokens (`oklch`)** | `design-system` | `C:/Users/HP/.agents/skills/design-system/scripts/generate-tokens.cjs` |
| **Logo Design & AI Generation** | Built-in (`scripts/logo/`) | [references/logo-design.md](references/logo-design.md) |
| **Corporate Identity (CIP) Mockups** | Built-in (`scripts/cip/`) | [references/cip-design.md](references/cip-design.md) |
| **SVG Icon Set Generation** | Built-in (`scripts/icon/`) | [references/icon-design.md](references/icon-design.md) |
| **Social / Ad / Web Banners** | `banner-design` | [references/banner-sizes-and-styles.md](references/banner-sizes-and-styles.md) |
| **Social Media Carousels & Posts** | Built-in (`references/`) | [references/social-photos-design.md](references/social-photos-design.md) |
| **HTML Pitch Decks & Slides** | `slides` + `design-system` | [references/slides-create.md](references/slides-create.md) |

---

## 2. Logo Design & Generation (`55+ Styles`, `30 Palettes`, `25 Industries`)

### Step 1: Search Logo Styles, Psychology & Design Briefs
Run the bundled BM25 logo intelligence script using its canonical path:

```powershell
# Generate a complete Logo Design Brief for a brand
python "C:/Users/HP/.agents/skills/design/scripts/logo/search.py" "tech startup modern" --design-brief -p "BrandName"

# Search specific domains (style | color | industry)
python "C:/Users/HP/.agents/skills/design/scripts/logo/search.py" "minimalist geometric" --domain style
python "C:/Users/HP/.agents/skills/design/scripts/logo/search.py" "fintech trust" --domain color
python "C:/Users/HP/.agents/skills/design/scripts/logo/search.py" "developer tools" --domain industry
```

### Step 2: Generate Logo Assets
- **Option A (GEMINI_API_KEY configured)**:
  ```powershell
  python "C:/Users/HP/.agents/skills/design/scripts/logo/generate.py" --brand "BrandName" --style minimalist --industry tech
  ```
- **Option B (Precision SVG / Vector Construction — Zero API Key Needed)**:
  Construct crisp, scalable geometric SVG logos directly using golden-ratio grid geometry (`viewBox="0 0 120 120"`), optical kerning, and light/dark lockup variants (`logo-mark.svg`, `logo-horizontal-light.svg`, `logo-horizontal-dark.svg`).

---

## 3. Corporate Identity Program — CIP (`50+ Deliverables`)

### Step 1: Search CIP Deliverables & Brand Applications
```powershell
# Generate a complete CIP Brief
python "C:/Users/HP/.agents/skills/design/scripts/cip/search.py" "tech startup" --cip-brief -b "BrandName"

# Search specific CIP domains (deliverable | style | industry | mockup)
python "C:/Users/HP/.agents/skills/design/scripts/cip/search.py" "business card letterhead" --domain deliverable
python "C:/Users/HP/.agents/skills/design/scripts/cip/search.py" "minimalist luxury" --domain style
```

### Step 2: Generate Mockups & Interactive HTML Brand Book
```powershell
# Generate CIP mockups (when GEMINI_API_KEY is set)
python "C:/Users/HP/.agents/skills/design/scripts/cip/generate.py" --brand "BrandName" --logo "./logo.png" --deliverable "business card" --industry "tech"

# Render an interactive HTML CIP Brand Presentation
python "C:/Users/HP/.agents/skills/design/scripts/cip/render-html.py" --brand "BrandName" --industry "tech" --images "./cip-output"
```

---

## 4. SVG Icon Design (`15 Styles`, `12 Categories`)

Generate cohesive SVG icons with consistent stroke weight (`1.5px` or `1.75px`), optical alignment within a `24×24` grid (`2px` live-area padding), and `currentColor` theming:

```powershell
# Generate via Gemini SVG script (when GEMINI_API_KEY is set)
python "C:/Users/HP/.agents/skills/design/scripts/icon/generate.py" --prompt "cloud telemetry" --style outlined --sizes "16,24,32,48" --output-dir ./icons
```
When generating SVG icons directly in code, always enforce:
- `viewBox="0 0 24 24"`, `fill="none"`, `stroke="currentColor"`, `stroke-width="1.75"`, `stroke-linecap="round"`, `stroke-linejoin="round"`.
- Never mix filled and outlined icon styles within the same navigation level.

---

## 5. Banners, Social Media Visuals & Slides

- **Banners (`banner-design`)**: Read [references/banner-sizes-and-styles.md](references/banner-sizes-and-styles.md). Build pixel-accurate HTML/CSS canvases at exact platform dimensions (e.g., `1500×500` X header, `1200×630` OG card, `1080×1080` square), inject brand tokens via `C:/Users/HP/.agents/skills/brand/scripts/inject-brand-context.cjs`, and export high-DPI PNGs (`deviceScaleFactor: 2`).
- **Social Photos**: Read [references/social-photos-design.md](references/social-photos-design.md) for platform dimensions (`1080×1350` IG Carousel, `1200×627` LinkedIn, `1280×720` YouTube Thumbnail) and typography safe zones.
- **Slides (`slides`)**: Read [references/slides-create.md](references/slides-create.md) and query `C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py`.

---

## 6. Reference Files

- [references/design-routing.md](references/design-routing.md) — Workflow decision matrix
- [references/logo-design.md](references/logo-design.md), [references/logo-style-guide.md](references/logo-style-guide.md), [references/logo-color-psychology.md](references/logo-color-psychology.md), [references/logo-prompt-engineering.md](references/logo-prompt-engineering.md)
- [references/cip-design.md](references/cip-design.md), [references/cip-deliverable-guide.md](references/cip-deliverable-guide.md), [references/cip-style-guide.md](references/cip-style-guide.md), [references/cip-prompt-engineering.md](references/cip-prompt-engineering.md)
- [references/icon-design.md](references/icon-design.md)
- [references/banner-sizes-and-styles.md](references/banner-sizes-and-styles.md) & [references/social-photos-design.md](references/social-photos-design.md)
- [references/slides-create.md](references/slides-create.md), [references/slides-layout-patterns.md](references/slides-layout-patterns.md), [references/slides-html-template.md](references/slides-html-template.md), [references/slides-copywriting-formulas.md](references/slides-copywriting-formulas.md), [references/slides-strategies.md](references/slides-strategies.md)
