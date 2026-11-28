# Outstanding Skills (`outstanding-skills`)

<p align="center">
  <a href="https://www.skillsdirectory.com/authors/abdullahmalik17"><img src="https://img.shields.io/badge/Skills%20Directory-20%20Grade--A%20Audited%20Skills-10b981?style=flat-square&logo=claude&logoColor=white" alt="Skills Directory 20 Grade-A audited skills" /></a>
  <a href="https://skillsmp.com/creators/abdullahmalik17"><img src="https://img.shields.io/badge/SkillsMP-133%20Indexed%20Skills-6366f1?style=flat-square" alt="SkillsMP 133 indexed skills" /></a>
  <a href="https://github.com/majiayu000/claude-skill-registry"><img src="https://img.shields.io/github/stars/majiayu000/claude-skill-registry?style=flat-square&label=100%2B%20Skills%20in%20claude-skill-registry&logo=github" alt="100+ skills in claude-skill-registry; live GitHub star count" /></a>
  <a href="https://github.com/AbdullahMalik17/outstanding-skills/blob/main/LICENSE"><img src="https://img.shields.io/github/license/AbdullahMalik17/outstanding-skills?style=flat-square" alt="MIT License" /></a>
  <a href="https://github.com/AbdullahMalik17/outstanding-skills/stargazers"><img src="https://img.shields.io/github/stars/AbdullahMalik17/outstanding-skills?style=flat-square" alt="GitHub stars" /></a>
</p>

> **The Universal, High-Craft Skill Hub for AI Coding Agents**  
> 30 production-grade multi-agent skills + 11 archived internal utilities, powered by 100+ deterministic Python & Node.js scripts, BM25 design/slide search engines, and on-demand reference manuals.

[![GitHub Repo](https://img.shields.io/badge/GitHub-AbdullahMalik17%2Foutstanding--skills-181717?logo=github)](https://github.com/AbdullahMalik17/outstanding-skills)
[![Agent Skills Standard](https://img.shields.io/badge/Standard-SKILL.md-blue)](#how-ai-agents-use-these-skills)
[![Compatible Agents](https://img.shields.io/badge/Agents-Antigravity%20%7C%20Claude%20Code%20%7C%20Cursor%20%7C%20Copilot%20%7C%20Codex%20%7C%20Windsurf-success)](#supported-ai-agents--directory-paths)

---

## Overview

**Outstanding Skills** is a centralized, cross-agent collection of specialized capabilities (`SKILL.md` workflows, deterministic scripts, datasets, and domain references) designed to work seamlessly across every modern AI coding agent:

- **Google Antigravity & Gemini CLI**
- **Claude Code**
- **Cursor**
- **GitHub Copilot**
- **OpenAI Codex**
- **Windsurf / Codeium**
- **OpenClaw, Qoder & Qwen**

Instead of stuffing massive instructions into a single global system prompt, each skill is structured as a modular, self-contained package that agents load **on demand**.

---

## How to Download & Install

You can install these skills **globally** (available in every project on your machine) or **per-project** using the `skills` CLI, `git clone`, or by asking your AI agent to install them for you.

### Option 1: Install via `npx skills` CLI (Recommended)

The [`skills`](https://www.npmjs.com/package/skills) CLI automatically detects all coding agents installed on your machine and links the skills into their respective global or workspace directories.

```bash
# Install ALL skills globally across all detected agents
npx skills add AbdullahMalik17/outstanding-skills -g -y

# Install a specific skill globally (e.g., ui-ux-pro-max, seo, agent-reach, review)
npx skills add AbdullahMalik17/outstanding-skills --skill ui-ux-pro-max -g -y
npx skills add AbdullahMalik17/outstanding-skills --skill seo -g -y
npx skills add AbdullahMalik17/outstanding-skills --skill agent-reach -g -y

# Install skills into the current project workspace only (.agents/skills/)
npx skills add AbdullahMalik17/outstanding-skills

# List all available skills in this repository before installing
npx skills add AbdullahMalik17/outstanding-skills --list
```

---

### Option 2: Direct Global Installation via `git clone` (`~/.agents`)

All modern agents natively support the universal `~/.agents/skills/` standard. Cloning directly into `~/.agents` makes every skill immediately available and easy to update via `git pull`.

#### Windows (PowerShell)
```powershell
# Clone directly into your global ~/.agents directory
git clone https://github.com/AbdullahMalik17/outstanding-skills.git "$HOME\.agents"

# Or if ~/.agents already exists, pull the latest changes:
git -C "$HOME\.agents" pull origin main
```

#### macOS / Linux (Bash / Zsh)
```bash
# Clone directly into your global ~/.agents directory
git clone https://github.com/AbdullahMalik17/outstanding-skills.git ~/.agents

# Optional: Symlink into agent-specific global skill folders if needed
mkdir -p ~/.claude ~/.cursor ~/.gemini
ln -sfn ~/.agents/skills ~/.claude/skills
ln -sfn ~/.agents/skills ~/.cursor/skills
ln -sfn ~/.agents/skills ~/.gemini/skills
```

---

### Option 3: Ask Your AI Agent to Download & Install It

Copy and paste the following prompt directly into **Antigravity, Claude Code, Cursor, Copilot, or Windsurf**:

> ```text
> Install the global agent skills from https://github.com/AbdullahMalik17/outstanding-skills into my global ~/.agents directory (or run `npx skills add AbdullahMalik17/outstanding-skills -g -y`), and verify that the skills in `skills/` are discoverable.
> ```

---

## How AI Agents Use These Skills

```mermaid
flowchart LR
    A["1. Startup Discovery\nAgent scans SKILL.md\nYAML frontmatter"] --> B["2. Intent Matching\nUser prompt or /slash\nmatches description"]
    B --> C["3. Spine Activation\nAgent reads full\nSKILL.md workflow"]
    C --> D["4. Deep Context & Scripts\nLoads references/*.md &\nruns scripts/*.py or *.cjs"]
    D --> E["5. Verification Gate\nValidates output before\ncompleting task"]
```

### 1. Progressive Disclosure (Zero Context Bloat)
1. **Frontmatter Indexing**: At session start, your agent reads only the `name` and `description` YAML frontmatter (~50 tokens per skill) from `~/.agents/skills/*/SKILL.md`.
2. **Dynamic Activation**: When your request matches a skill's trigger intent (or you type `/skill-name`), the agent reads that skill's `SKILL.md` execution spine into active context.
3. **Selective Reference Loading**: Detailed lookup tables, style matrices, and platform guides live inside `references/` and `data/` and are read **only** when the specific sub-task requires them.
4. **Deterministic Script Execution**: Where LLMs alone might guess, skills invoke local Python (`.py`) or Node.js (`.cjs`) scripts in `scripts/` (such as BM25 search engines, AST/HTML auditors, and token synchronizers) and use the verified output.
5. **Pre-Delivery Verification Gate**: Every skill ends with a concrete verification checklist or validator script that the agent must pass before finishing.

### 2. How to Trigger a Skill
- **Natural Language (Automatic)**: Simply describe your goal. The agent matches your intent against the skill descriptions automatically:
  - *"Design a dark-mode fintech dashboard with shadcn/ui and Tailwind v4"* → Activates **`ui-ux-pro-max`** + **`ui-styling`**
  - *"Audit this repository for OWASP Top 10 security vulnerabilities and logic bugs"* → Activates **`review`**, **`review-security`**, and **`review-bugbot`**
  - *"Run a technical SEO, Schema.org JSON-LD, and AI Search (GEO) audit"* → Activates **`seo`**
  - *"Research what developers on Reddit, Hacker News, X, and GitHub say about Next.js 16"* → Activates **`agent-reach`**
- **Explicit Slash Commands / Mentions**: Force activation in any supporting agent by invoking the skill name:
  - `/ui-ux-pro-max`, `/ui-styling`, `/design-system`, `/design`, `/brand`, `/banner-design`, `/slides`, `/visualize`
  - `/review`, `/review-bugbot`, `/review-security`, `/autopilot`, `/split-to-prs`, `/goal`, `/loop`
  - `/agent-reach`, `/context7-mcp`, `/seo`, `/deploy-with-vercel`, `/new-repo`, `/share`
  - `/create-skill`, `/create-rule`, `/create-hook`, `/create-subagent`, `/mcp-builder`, `/mcp-apps-builder`

---

## Global Skill Catalog (`skills/`)

### 1. Design, UI/UX & Brand Craft (8 Skills)

| Skill | Path | Capabilities & Highlights |
| :--- | :--- | :--- |
| **`ui-ux-pro-max`** | [`skills/ui-ux-pro-max`](skills/ui-ux-pro-max/SKILL.md) | Master UI/UX design intelligence system with a local **BM25 search engine** covering **79 visual styles**, **192 product palettes**, **74 font pairings**, **119 UX laws**, **105 icons**, **17 GSAP animation presets**, **25 chart types**, and **22 framework stacks**, plus strict anti-AI-slop craft laws. |
| **`ui-styling`** | [`skills/ui-styling`](skills/ui-styling/SKILL.md) | High-craft component styling with **shadcn/ui**, **Radix UI**, **Tailwind CSS (v4 & v3)**, `oklch()` tonal surface architecture, asymmetric Bento grids, and micro-interactions. |
| **`design-system`** | [`skills/design-system`](skills/design-system/SKILL.md) | **3-Layer Token Architecture** (`Primitive → Semantic → Component`) using `oklch()` color science, optical typography scales, motion tokens, and theme architectures. |
| **`design`** | [`skills/design`](skills/design/SKILL.md) | Unified creative production hub: **logo generation** (55 styles, 30 palettes, 25 industries), **50 Corporate Identity Program (CIP) mockups**, **SVG icon sets** (15 styles), and social/ad visuals. |
| **`brand`** | [`skills/brand`](skills/brand/SKILL.md) | Brand identity, voice frameworks, messaging matrices, color extraction, asset validation, and automated sync between `docs/brand-guidelines.md` and CSS/JSON design tokens. |
| **`banner-design`** | [`skills/banner-design`](skills/banner-design/SKILL.md) | Pixel-accurate social media covers, ad campaigns, Open Graph cards, website hero banners, and print assets across **22 art direction styles** with high-DPI export. |
| **`slides`** | [`skills/slides`](skills/slides/SKILL.md) | Persuasive 16:9 interactive HTML pitch decks and presentations with **Chart.js 4**, **Duarte Sparkline narrative pacing**, copywriting formulas, and BM25 layout selection. |
| **`visualize`** | [`skills/visualize`](skills/visualize/SKILL.md) | High-signal system architecture diagrams, flowcharts, timelines, data charts, and interactive HTML visual explainers. |

### 2. Code Review, PR Automation & Engineering Execution (7 Skills)

| Skill | Path | Capabilities & Highlights |
| :--- | :--- | :--- |
| **`review`** | [`skills/review`](skills/review/SKILL.md) | Universal code review router orchestrating Bug/Logic Review, Security Audit, or Combined Full Review across uncommitted changes, branches, or GitHub Pull Requests. |
| **`review-bugbot`** | [`skills/review-bugbot`](skills/review-bugbot/SKILL.md) | Adversarial staff-engineer bug hunter focused strictly on demonstrable functional bugs, race conditions, null-pointer risks, and regressions—with zero style nitpicks. |
| **`review-security`** | [`skills/review-security`](skills/review-security/SKILL.md) | Adversarial AppSec & **OWASP Top 10** auditor checking for injection vectors, broken access controls, SSRF, auth flaws, and exposed secrets. |
| **`autopilot`** | [`skills/autopilot`](skills/autopilot/SKILL.md) | Autonomous PR merge-readiness loop: resolves merge conflicts, triages human & bot review comments, and fixes failing CI checks until green. |
| **`split-to-prs`** | [`skills/split-to-prs`](skills/split-to-prs/SKILL.md) | Decomposes large branches or dirty working trees into small, atomic, reviewer-aligned Pull Requests with non-destructive backup snapshots. |
| **`goal`** | [`skills/goal`](skills/goal/SKILL.md) | Evidence-first execution loop and requirement-by-requirement **Completion Audit** to drive complex multi-step engineering tasks to 100% verified completion. |
| **`loop`** | [`skills/loop`](skills/loop/SKILL.md) | Recurring schedule and event-driven cadence runner (e.g., `/loop 5m check deploy status`) for continuous monitoring and polling tasks. |

### 3. Search, Documentation, SEO & Multi-Platform Research (3 Skills)

| Skill | Path | Capabilities & Highlights |
| :--- | :--- | :--- |
| **`agent-reach`** | [`skills/agent-reach`](skills/agent-reach/SKILL.md) | Multi-platform research router across **16 platforms**: Exa Web Search, Jina Reader, GitHub, YouTube, Reddit, X/Twitter, LinkedIn, Bilibili, XiaoHongShu, V2EX, Xiaoyuzhou Podcast, Xueqiu Stocks, Facebook, Instagram, Boss Zhipin, and RSS. |
| **`context7-mcp`** | [`skills/context7-mcp`](skills/context7-mcp/SKILL.md) | Fetches version-accurate official documentation and code examples for modern frameworks (React 19, Next.js 15/16, Tailwind v4, Prisma, Supabase, Stripe, Zod) via **Context7 MCP** with `llms.txt` fallback. |
| **`seo`** | [`skills/seo`](skills/seo/SKILL.md) | Deterministic **SEO, GEO (AI Search), AEO, Core Web Vitals (LCP/INP/CLS), Schema.org JSON-LD, E-E-A-T, and GitHub Repo SEO** suite powered by **89 Python analysis scripts** and **16 sub-skills**. |

### 4. Deployment, Git & Cloud Backup (3 Skills)

| Skill | Path | Capabilities & Highlights |
| :--- | :--- | :--- |
| **`deploy-with-vercel`** | [`skills/deploy-with-vercel`](skills/deploy-with-vercel/SKILL.md) | End-to-end Vercel deployment pipeline using **Vercel CLI (`npx vercel`)** or **Vercel MCP**, with pre-deploy build verification, environment checks, and live URL tracking. |
| **`new-repo`** | [`skills/new-repo`](skills/new-repo/SKILL.md) | Safe Git initialization, `.gitignore` & secret leak inspection, remote creation via **GitHub CLI (`gh repo create`)**, and initial branch push. |
| **`share`** | [`skills/share`](skills/share/SKILL.md) | Beginner-friendly, jargon-free project backup and private GitHub repository sync with automatic secret protection. |

### 5. Agent Engineering, MCP, Go CI/Release & Growth (9 Skills)

| Skill | Path | Capabilities & Highlights |
| :--- | :--- | :--- |
| **`mcp-builder`** | [`skills/mcp-builder`](skills/mcp-builder/SKILL.md) | End-to-end guide for building production-grade **Model Context Protocol (MCP)** servers in TypeScript (MCP SDK) and Python (FastMCP), with evaluation harnesses and best-practice references. |
| **`mcp-apps-builder`** | [`skills/mcp-apps-builder`](skills/mcp-apps-builder/SKILL.md) | Build, debug, migrate, and verify TypeScript **MCP servers and interactive MCP Apps** with `mcp-use`, covering tools, resources, React Views, OAuth, middleware, and Skills over MCP. |
| **`create-skill`** | [`skills/create-skill`](skills/create-skill/SKILL.md) | Master skill engineering system for authoring, auditing, and synchronizing modular `SKILL.md` packages across all installed coding agents. |
| **`create-rule`** | [`skills/create-rule`](skills/create-rule/SKILL.md) | Authors persistent coding rules and project instructions across `AGENTS.md`, `GEMINI.md`, `CLAUDE.md`, `.github/copilot-instructions.md`, `.agents/rules/*.md`, and `.cursor/rules/*.mdc`. |
| **`create-hook`** | [`skills/create-hook`](skills/create-hook/SKILL.md) | Builds deterministic lifecycle hooks (pre/post tool execution, shell guards, auto-formatters on edit, and Git pre-commit/pre-push hooks) across Antigravity, Claude Code, Cursor, and Git. |
| **`create-subagent`** | [`skills/create-subagent`](skills/create-subagent/SKILL.md) | Designs specialized subagents with isolated context windows, custom system prompts, and least-privilege tool access across Claude Code, Antigravity, and Cursor. |
| **`go-ci-release`** | [`skills/go-ci-release`](skills/go-ci-release/SKILL.md) | Go 1.25+/1.26+ CI & Release Engineering: migrates `.golangci.yaml` from v1 to v2, resolves `go vet`/lint/`govulncheck`/test errors, and ships SemVer releases via GoReleaser v2 & GHCR. |
| **`agentic-2026`** | [`skills/agentic-2026`](skills/agentic-2026/SKILL.md) | Upgrades AI agent runtimes to late-2026 standards: SSRF network firewalls, prompt-injection structural defense, smart multi-model cost routing, MCP/A2A, universal `SKILL.md`, and everyday-user UX. |
| **`oss-growth-marketing`** | [`skills/oss-growth-marketing`](skills/oss-growth-marketing/SKILL.md) | Live internet achievement audits and native multi-channel open-source launch campaigns (Show HN, X/Twitter, Reddit, LinkedIn, Product Hunt, YouTube demo scripts, and Urdu/regional outreach). |

---

## Archived Cursor / Codex Internals (`archived-cursor-internals/`)

Preserved internal reference skills and SDK type definitions for Cursor / Codex environments:

- [`automate`](archived-cursor-internals/automate/SKILL.md) — Interactive Codex Automation creator
- [`canvas`](archived-cursor-internals/canvas/SKILL.md) — Live React analytical canvas & TypeScript SDK definitions (`sdk/*.d.ts`)
- [`migrate-to-builds`](archived-cursor-internals/migrate-to-builds/SKILL.md) — Cloud Agent prebuilt environment compatibility tester
- [`migrate-to-skills`](archived-cursor-internals/migrate-to-skills/SKILL.md) — Rule (`.mdc`) and slash command converter to `SKILL.md` format
- [`onboard`](archived-cursor-internals/onboard/SKILL.md) — Interactive onboarding flow
- [`origin`](archived-cursor-internals/origin/SKILL.md) — Origin CLI setup and authentication repair
- [`rename-chat`](archived-cursor-internals/rename-chat/SKILL.md) — Context-aware chat session renaming
- [`sdk`](archived-cursor-internals/sdk/SKILL.md) — Programmatic agent orchestration guide (`@cursor/sdk` / `cursor-sdk`)
- [`shell`](archived-cursor-internals/shell/SKILL.md) — Direct literal shell command execution
- [`statusline`](archived-cursor-internals/statusline/SKILL.md) — Custom CLI status bar configuration
- [`update-cli-config`](archived-cursor-internals/update-cli-config/SKILL.md) & [`update-cursor-settings`](archived-cursor-internals/update-cursor-settings/SKILL.md) — CLI and IDE configuration management

---

## Repository Architecture

```text
outstanding-skills/
├── README.md                        # Global documentation, catalog & installation guide
├── skills/                          # 30 Universal Multi-Agent Production Skills
│   ├── agent-reach/                 # 16-platform research router + platform references
│   ├── agentic-2026/                # Late-2026 agentic security, cost routing & MCP/A2A
│   ├── autopilot/                   # Autonomous PR merge-readiness loop
│   ├── banner-design/               # 22-style banner design system
│   ├── brand/                       # Brand identity, voice & token sync scripts (.cjs)
│   ├── context7-mcp/                # Version-accurate library docs via Context7 + llms.txt
│   ├── create-hook/                 # Cross-agent lifecycle & Git hook generator
│   ├── create-rule/                 # Multi-agent rules author (AGENTS.md, CLAUDE.md, etc.)
│   ├── create-skill/                # Master cross-agent skill authoring system
│   ├── create-subagent/             # Isolated specialist subagent designer
│   ├── deploy-with-vercel/          # Vercel CLI & MCP deployment pipeline
│   ├── design/                      # Logos, 50 CIP mockups, SVG icons & brand production
│   ├── design-system/               # 3-layer oklch() tokens & slide decision data
│   ├── go-ci-release/               # Go CI/CD, golangci-lint v2 & GoReleaser v2
│   ├── goal/                        # Evidence-first execution & completion audit engine
│   ├── loop/                        # Recurring task & cadence runner
│   ├── mcp-apps-builder/            # TypeScript MCP servers & interactive Views (mcp-use)
│   ├── mcp-builder/                 # MCP server engineering & evaluation (TS & FastMCP)
│   ├── new-repo/                    # Safe git init & gh repo create workflow
│   ├── oss-growth-marketing/        # Multi-channel OSS launch & growth campaigns
│   ├── review/                      # Code review router (Bugbot + Security + Full)
│   ├── review-bugbot/               # High-precision bug, logic & concurrency reviewer
│   ├── review-security/             # Adversarial AppSec & OWASP Top 10 auditor
│   ├── seo/                         # 89 Python scripts + 16 sub-skills for SEO/GEO/CWV
│   ├── share/                       # One-command private GitHub project backup
│   ├── slides/                      # Interactive HTML pitch decks & Chart.js engine
│   ├── split-to-prs/                # Atomic PR decomposition workflow
│   ├── ui-styling/                  # shadcn/ui, Radix & Tailwind v4/v3 surface styling
│   ├── ui-ux-pro-max/               # BM25 design intelligence engine + datasets + scripts
│   └── visualize/                   # Architecture diagrams, charts & visual explainers
└── archived-cursor-internals/       # 11 Archived Cursor/Codex internal skills & Canvas SDK
```

---

## Supported AI Agents & Directory Paths

| AI Coding Agent | Global Skills Path | Workspace Skills Path |
| :--- | :--- | :--- |
| **Universal Standard** | `~/.agents/skills/<skill>/SKILL.md` | `<repo>/.agents/skills/<skill>/SKILL.md` |
| **Google Antigravity / Gemini** | `~/.gemini/antigravity/skills/` or `~/.agents/skills/` | `<repo>/.agents/skills/` or `<repo>/.gemini/skills/` |
| **Claude Code** | `~/.claude/skills/<skill>/SKILL.md` | `<repo>/.claude/skills/<skill>/SKILL.md` |
| **Cursor** | `~/.cursor/skills/<skill>/SKILL.md` | `<repo>/.cursor/skills/<skill>/SKILL.md` |
| **GitHub Copilot** | `~/.copilot/skills/` or `~/.agents/skills/` | `<repo>/.github/skills/` or `<repo>/.agents/skills/` |
| **OpenAI Codex** | `~/.codex/skills/` or `~/.agents/skills/` | `<repo>/.agents/skills/` |
| **Windsurf** | `~/.codeium/windsurf/skills/` | `<repo>/.windsurf/skills/` |

---

## Requirements for Helper Scripts

All `SKILL.md` workflows work out of the box with zero dependencies. Some advanced deterministic scripts inside `skills/*/scripts/` optionally use:
- **Python 3.10+** (used by `ui-ux-pro-max` BM25 search engine and `seo` 89 audit scripts)
- **Node.js 18+** (used by `brand` token synchronization & validation scripts and `npx skills`)
- **GitHub CLI (`gh`)** (used by `new-repo`, `share`, `autopilot`, and `split-to-prs`)

---

## License

MIT © [Abdullah](https://github.com/AbdullahMalik17)
