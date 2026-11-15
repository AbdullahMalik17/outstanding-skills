---
name: brand
description: >-
  Establish, audit, and synchronize brand identity, voice frameworks, messaging matrices,
  color palettes, typography specs, logo usage rules, and design tokens. Use when creating
  brand guidelines, defining tone of voice, syncing docs/brand-guidelines.md to CSS/JSON
  design tokens, or checking marketing and UI assets for brand consistency.
---

# Brand — Identity, Voice, Messaging & Token Sync System

Create and enforce cohesive brand systems across copy, visual identity, UI tokens, and creative assets.

---

## 1. Quick Start & Automation Scripts (Canonical Paths)

Run these Node.js helper scripts from any project workspace:

```powershell
# 1. Extract brand context from docs/brand-guidelines.md for prompt injection
node "C:/Users/HP/.agents/skills/brand/scripts/inject-brand-context.cjs"
node "C:/Users/HP/.agents/skills/brand/scripts/inject-brand-context.cjs" --json

# 2. Synchronize docs/brand-guidelines.md -> assets/design-tokens.json & assets/design-tokens.css
node "C:/Users/HP/.agents/skills/brand/scripts/sync-brand-to-tokens.cjs"

# 3. Validate an image/creative asset against naming, dimension, and format standards
node "C:/Users/HP/.agents/skills/brand/scripts/validate-asset.cjs" "<asset-path>"

# 4. Extract or compare image colors against the approved brand palette
node "C:/Users/HP/.agents/skills/brand/scripts/extract-colors.cjs" --palette
node "C:/Users/HP/.agents/skills/brand/scripts/extract-colors.cjs" "<image-path>"
```

**Starter Template**: Copy [templates/brand-guidelines-starter.md](templates/brand-guidelines-starter.md) to `docs/brand-guidelines.md` when initializing a new brand.

---

## 2. Subcommand & Task Routing Table

Load only the reference file matching the user's immediate request:

| Task / Subcommand | Reference File | What It Covers |
| :--- | :--- | :--- |
| **`create` / New Brand Guidelines** | [references/brand-guideline-template.md](references/brand-guideline-template.md) | Complete structure for `docs/brand-guidelines.md` |
| **`update` / Sync to Tokens** | [references/update.md](references/update.md) | Updating brand identity and syncing to JSON/CSS tokens |
| **`voice` / Tone of Voice** | [references/voice-framework.md](references/voice-framework.md) | Personality dimensions, vocabulary Do/Don't, tone by channel |
| **`messaging` / Positioning** | [references/messaging-framework.md](references/messaging-framework.md) | Value proposition, elevator pitch, pillar proof points, objection handling |
| **`visual` / Visual Identity** | [references/visual-identity.md](references/visual-identity.md) | Aesthetic direction, imagery rules, graphic motifs, surface treatments |
| **`colors` / Palette Architecture** | [references/color-palette-management.md](references/color-palette-management.md) | Primary/secondary/semantic scales, `oklch`/HSL specs, WCAG contrast |
| **`typography` / Font System** | [references/typography-specifications.md](references/typography-specifications.md) | Display + Sans + Mono triad, fluid scales, optical tracking |
| **`logo` / Logo Rules** | [references/logo-usage-rules.md](references/logo-usage-rules.md) | Clear space, minimum sizes, lockup variants, misuse prohibitions |
| **`assets` / File Organization** | [references/asset-organization.md](references/asset-organization.md) | Folder hierarchy, kebab-case naming conventions, export formats |
| **`review` / Brand Audit** | [references/consistency-checklist.md](references/consistency-checklist.md) & [references/approval-checklist.md](references/approval-checklist.md) | Pre-launch compliance audit across copy, UI, and visual deliverables |

---

## 3. Pre-Delivery Brand Verification Gate

- [ ] Brand guidelines live in `docs/brand-guidelines.md` (single source of truth).
- [ ] `sync-brand-to-tokens.cjs` has been run so `assets/design-tokens.json` and `assets/design-tokens.css` match `docs/brand-guidelines.md`.
- [ ] Voice attributes include concrete **Write This / Not That** examples rather than vague adjectives.
- [ ] Color palette passes WCAG AA (`>= 4.5:1` normal text, `>= 3:1` UI components) in both Light and Dark modes.
