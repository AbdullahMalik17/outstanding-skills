---
name: slides
description: >-
  Create persuasive, high-craft HTML presentations and pitch decks with Chart.js 4 data
  visualizations, 3-layer design tokens, Duarte Sparkline narrative arcs, copywriting
  formulas, and responsive 16:9 slide layouts. Use when building investor pitch decks,
  technical presentations, executive summaries, sales decks, or interactive HTML slide shows.
---

# Slides — Strategic HTML Presentations & Pitch Deck Engine

Create boardroom-grade, interactive HTML slide decks powered by **3-layer design tokens**, **Chart.js 4**, **Duarte Sparkline emotional pacing**, and **BM25 contextual slide search**.

---

## 1. Execution Spine

1. **Query the Slide Decision Engine**:
   ```powershell
   # Search deck structure & emotional arc
   python "C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py" "<deck topic or goal>"

   # Get contextual layout + emotion recommendation for a specific slide number
   python "C:/Users/HP/.agents/skills/design-system/scripts/search-slides.py" "<slide intent>" --context --position 2 --total 10
   ```
2. **Read the Creation Runbook**:
   Load [references/create.md](references/create.md) for the step-by-step HTML generation and validation workflow.
3. **Consult Specialized References as Needed**:
   - [references/layout-patterns.md](references/layout-patterns.md) — 25 spatial slide layouts (Bento, Split 60/40, Metric Hero, Comparison Matrix)
   - [references/html-template.md](references/html-template.md) — Responsive `16:9` HTML/CSS/JS deck shell with keyboard navigation (`←` / `→` / `Space`) and progress bar
   - [references/copywriting-formulas.md](references/copywriting-formulas.md) — PAS, AIDA, FAB, SCQA, and punchy headline formulas
   - [references/slide-strategies.md](references/slide-strategies.md) — 15 complete deck blueprints (Investor Pitch, Product Launch, Technical Architecture, QBR)
4. **Validate Token & Visual Compliance**:
   ```powershell
   python "C:/Users/HP/.agents/skills/design-system/scripts/slide-token-validator.py" "<path-to-deck.html>"
   ```
