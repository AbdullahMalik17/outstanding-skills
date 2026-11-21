---
name: visualize
description: >-
  Create clear, high-craft data visualizations, architecture diagrams, flowcharts, timelines,
  charts, and interactive HTML visual explainers. Use when the user invokes /visualize or
  asks to visualize data, draw a diagram, chart metrics, explain a system architecture
  visually, or build an interactive visual artifact.
---

# Visualize — Diagrams, Charts & Interactive Visual Explainers

Communicate complex data, systems, and workflows with the **highest-signal visual format** across any coding agent.

---

## 1. Choose the Right Visual Medium

Select the most effective representation before authoring:

| User Need | Best Format | How to Deliver |
| :--- | :--- | :--- |
| **Structured rows, comparisons, matrices (`<= 8` columns)** | **GitHub-Flavored Markdown Table** | Render inline in chat with aligned columns and status indicators. |
| **System architecture, sequence flows, state machines, ERDs** | **Mermaid Diagram (`mermaid` code block)** | Render inline in chat using supported Mermaid types (`flowchart TD/LR`, `sequenceDiagram`, `stateDiagram-v2`, `classDiagram`, `erDiagram`, `xychart-beta`). |
| **Multi-series charts, interactive simulations, D3/Canvas plots, UI mockups, dense dashboards** | **Self-Contained Interactive HTML Artifact** | Build a single standalone `.html` file using the design rules in `references/` and open/link it for the user. |

---

## 2. Mermaid Diagram Rules (Zero Syntax Errors)

1. **Supported Types Only**: Use `flowchart TD`, `flowchart LR`, `sequenceDiagram`, `stateDiagram-v2`, `classDiagram`, `erDiagram`, or `xychart-beta`.
2. **Always Quote Special Labels**: Any node label containing parentheses, brackets, slashes, or colons MUST be wrapped in double quotes:
   - ✅ `api["API Gateway (v2) — /auth"]`
   - ❌ `api[API Gateway (v2) — /auth]`
3. **Visual Clarity**: Group related nodes with `subgraph`, keep flow direction consistent (`LR` for pipelines/timelines, `TD` for hierarchies), and limit a single diagram to `<= 18` nodes for readability.

---

## 3. Interactive HTML Visualization Rules

When building an interactive HTML chart, explainer, or mockup, consult the specialized reference files in this skill directory:
- [references/foundations.md](references/foundations.md) — Typography, theme-aware tokens, layout density, and accessibility invariants
- [references/charts.md](references/charts.md) — Quantitative chart selection, D3/SVG scales, direct series labeling, and zero-baseline laws
- [references/components.md](references/components.md) — Interactive controls, comparison matrices, metric cards, and simulation sliders
- [references/diagrams.md](references/diagrams.md) — Custom SVG/HTML architectural diagrams and animated signal flows
- [references/mockups.md](references/mockups.md) — High-craft UI mockups and interactive prototypes
- [references/art.md](references/art.md) — Editorial SVG illustrations and generative canvas visuals
- [references/catalog.md](references/catalog.md) — Token and component class reference

### Non-Negotiable Data & Design Invariants
1. **Self-Describing Plots**: Every chart must include a specific metric title (*"P99 API Latency by Region (ms)"*, never *"Metrics"*), axis labels with units, a clear legend, and a source/time-range caption.
2. **First Paint Value**: The visualization must communicate its primary insight immediately on load without requiring hover or setup.
3. **Tabular Numerals & Truthful Encoding**: Use `font-variant-numeric: tabular-nums` on all numbers; start bar/area charts at `0`; never fabricate data points.
