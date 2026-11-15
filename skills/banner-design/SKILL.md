---
name: banner-design
description: >-
  Design high-converting, pixel-accurate banners for social media covers, ad campaigns,
  Open Graph cards, website hero sections, and print assets across 22 art direction styles.
  Use when designing X/Twitter headers, LinkedIn covers, YouTube channel art, Instagram
  stories/posts, Google Display ads, or Open Graph preview images.
---

# Banner Design — Multi-Format Creative Banner System

Design unmistakable banners across social, ad, web, and print formats by combining **UI/UX Pro Max design intelligence**, **precision HTML/CSS art direction**, and **high-DPI browser/Playwright image export**.

---

## 1. Execution Workflow

### Step 1: Lock Requirements & Platform Dimensions
Identify (infer from context or ask concisely if missing):
1. **Platform & Exact Size** (see Section 2 Quick Reference or [references/banner-sizes-and-styles.md](references/banner-sizes-and-styles.md)).
2. **Core Copy**: Eyebrow badge, Headline (`<= 7 words`), Subtext (`<= 14 words`), single CTA button, and brand mark.
3. **Art Direction Archetype**: Select 1–3 complementary styles from the 22 styles in [references/banner-sizes-and-styles.md](references/banner-sizes-and-styles.md).

### Step 2: Query Design Intelligence & Brand Context
Run the local design intelligence engine and brand context extractor:

```powershell
# 1. Get palette, typography, and style rules from ui-ux-pro-max
python "C:/Users/HP/.agents/skills/ui-ux-pro-max/scripts/search.py" "<industry> <style> banner" --design-system

# 2. If docs/brand-guidelines.md exists in the workspace, extract brand tokens
node "C:/Users/HP/.agents/skills/brand/scripts/inject-brand-context.cjs" --json
```

### Step 3: Build Pixel-Accurate HTML/CSS Banner Canvases
Create self-contained HTML banner files sized to the exact target pixel dimensions (`width: <W>px; height: <H>px; overflow: hidden; position: relative;`) applying these high-craft rules:
- **Safe Zone Law**: Keep all critical typography, logos, and CTAs within the central **75–80% safe zone** so profile avatars and mobile cropping never clip text.
- **Optical Typography**:
  - Load Google Fonts (`Instrument Serif`, `Geist`, `Plus Jakarta Sans`, `Space Grotesk`, or `JetBrains Mono`).
  - Headline: tight tracking (`letter-spacing: -0.03em`), `line-height: 1.04`, `text-wrap: balance`.
- **Rich Visual Depth (No Flat Boilerplate)**:
  - Layer subtle SVG noise grain (`opacity: 0.02`), architectural `1px` grid hairlines (`rgba(255,255,255,0.07)`), radial spotlight glows, and miniature product UI mockups or bespoke SVG geometric art.
  - If AI background imagery is needed and `GEMINI_API_KEY` is configured, use `C:/Users/HP/.agents/skills/design/scripts/` or the built-in image generator tool with `"no text, no letters, no watermark"`.

### Step 4: Export High-Resolution PNGs (`2x` Retina Scale)
Render the HTML canvas to PNG at exact dimensions using Playwright, Chrome headless, or the browser tool:

```powershell
# Option A: Quick headless Edge/Chrome screenshot on Windows at exact pixel size
msedge --headless --disable-gpu --window-size=1500,500 --screenshot="banner-1500x500.png" "file:///path/to/banner.html"
```
Or use Playwright / Chrome DevTools MCP (`deviceScaleFactor: 2`) for crisp retina output. Save exports under `assets/banners/<campaign>/<style>-<width>x<height>.png`.

---

## 2. Platform Dimension Quick Reference

| Platform | Asset Type | Exact Size (px) | Aspect Ratio | Safe Zone / Notes |
| :--- | :--- | :--- | :--- | :--- |
| **X / Twitter** | Profile Header | `1500 × 500` | `3:1` | Bottom-left `400×200px` covered by avatar |
| **LinkedIn** | Personal Cover | `1584 × 396` | `4:1` | Bottom-left `350×200px` covered by avatar |
| **LinkedIn** | Company Cover / Post | `1200 × 627` | `1.91:1` | Central `80%` safe zone |
| **Open Graph / Web** | Social Share (`og:image`) | `1200 × 630` | `1.91:1` | Text large enough to read at `400px` thumbnail width |
| **YouTube** | Channel Banner | `2560 × 1440` | `16:9` | Critical safe area: central `1546 × 423px` |
| **YouTube** | Video Thumbnail | `1280 × 720` | `16:9` | Max 4 words of bold high-contrast text; avoid bottom-right timestamp |
| **Instagram** | Square / Carousel / Story | `1080×1080` / `1080×1350` / `1080×1920` | `1:1` / `4:5` / `9:16` | Leave top `250px` & bottom `340px` clear on Stories |
| **Google Display** | Med Rect / Leaderboard | `300 × 250` / `728 × 90` | `6:5` / `8:1` | Keep text under 20% of canvas area; 1 clear CTA button |

Full 22 art styles and extended size tables: [references/banner-sizes-and-styles.md](references/banner-sizes-and-styles.md)
