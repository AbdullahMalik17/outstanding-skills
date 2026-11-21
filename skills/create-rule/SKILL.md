---
name: create-rule
description: >-
  Create persistent AI coding rules and project instructions across all agent formats
  (AGENTS.md, GEMINI.md, CLAUDE.md, .github/copilot-instructions.md, .agents/rules/*.md,
  and .cursor/rules/*.mdc). Use when the user wants to add coding standards, enforce
  architectural conventions, set up file-scoped rules, or unify rules across agents.
---

# Create Rule — Universal Multi-Agent Rules & Instructions Author

Create concise, enforceable coding rules and architectural guardrails across **every AI coding agent**.

---

## 1. Cross-Agent Rule Locations & Formats

| Target Agent / Scope | File Path | Format & Trigger Mechanism |
| :--- | :--- | :--- |
| **Universal (All Agents: Codex, Antigravity, Cursor, Copilot, Qoder)** | `<repo>/AGENTS.md` | Standard Markdown at repo root (or nested subdirectories). Loaded automatically. |
| **Google Gemini / Antigravity** | `<repo>/GEMINI.md` or `<repo>/.agents/rules/<name>.md` | Markdown with optional frontmatter (`trigger: always_on \| glob \| model_decision`, `globs: "**/*.ts"`). |
| **Claude Code** | `<repo>/CLAUDE.md` or `~/.claude/CLAUDE.md` | Standard Markdown loaded automatically at session start. |
| **GitHub Copilot (VS Code & CLI)** | `<repo>/.github/copilot-instructions.md` or `.github/instructions/<name>.instructions.md` | Markdown; `.instructions.md` supports `applyTo: "**/*.tsx"` frontmatter. |
| **Cursor** | `<repo>/.cursor/rules/<name>.mdc` | Markdown with frontmatter (`description`, `globs`, `alwaysApply`). |

> **Best Practice for Universal Projects**: Put core project-wide architecture, build/test commands, and coding conventions in **`AGENTS.md`** at the repository root (supported natively by Antigravity/Gemini, Codex, Cursor, Qoder, and Copilot), and use `.agents/rules/<topic>.md` or `.cursor/rules/<topic>.mdc` for file-glob-specific rules.

---

## 2. Rule Authoring Templates

### Template A: Universal `AGENTS.md` (Project Root)
```markdown
# Project Engineering Rules

## Build, Test & Verification Commands
- Install: `pnpm install`
- Typecheck: `pnpm typecheck`
- Targeted Test: `pnpm vitest run <path>`

## Architectural & Code Conventions
- Use TypeScript strict mode; never use `any` or `@ts-ignore`.
- All database queries in `src/server/db/` must scope by `orgId`.
- Use 3-layer `oklch()` design tokens from `src/styles/globals.css`; never hardcode hex colors.
```

### Template B: File-Scoped Rule (`.agents/rules/<name>.md` & `.cursor/rules/<name>.mdc`)
```markdown
---
description: Enforce strict validation and tenant isolation in API route handlers
globs: "**/app/api/**/*.ts, **/src/routes/**/*.ts"
trigger: glob
alwaysApply: false
---

# API Route Handler Standards

1. Validate every request body and query parameter with a `zod` schema before business logic.
2. Require session authentication and scope every query by `session.orgId`.
3. Return structured error payloads `{ error: { code, message } }` with appropriate HTTP status codes.
```

---

## 3. Quality Checklist for Rules

- [ ] **Concise (`< 100` lines per rule file)**: Every line in an `always_on` rule consumes context on every turn.
- [ ] **One Concern Per Scoped Rule**: Split API rules, UI styling rules, and test rules into separate glob-scoped files.
- [ ] **Concrete Do / Don't Code Examples**: Show the exact 5-line pattern to avoid and the 5-line pattern to use.
