---
name: create-skill
description: >-
  Design, author, audit, and synchronize high-impact Agent Skills (SKILL.md + scripts +
  references) across all installed coding agents (Gemini/Antigravity, GitHub Copilot, Qoder,
  OpenAI Codex, Claude Code, Cursor, OpenClaw, and Qwen). Use when creating a new skill,
  upgrading an existing skill, or syncing skills across agents.
---

# Create Skill — Master Cross-Agent Skill Engineering System

Create modular, deterministic, high-craft skills that work seamlessly across **every installed AI coding agent on this machine**.

---

## 1. Canonical Multi-Agent Architecture

All personal/global skills live in the **Canonical Skill Hub**:
- **Canonical Path**: `C:\Users\HP\.agents\skills\<skill-name>\SKILL.md`
- **Project-Scoped Path** (only when meant to be committed to a specific git repo): `<repo>/.agents/skills/<skill-name>/SKILL.md`

After creating or updating any global skill in `C:\Users\HP\.agents\skills\`, run the synchronization script so the skill is immediately linked into **Gemini/Antigravity, Claude Code, OpenAI Codex, GitHub Copilot, Qoder, Cursor, OpenClaw, and Qwen**:

```powershell
powershell -ExecutionPolicy Bypass -File "C:\Users\HP\.agents\sync-skills.ps1"
```

---

## 2. Anatomy of an Outstanding Skill

```text
C:\Users\HP\.agents\skills\<skill-name>\
├── SKILL.md              # Required: Concise (< 350 lines) execution spine & verification gate
├── scripts/              # Optional: Deterministic Python (.py) or Node (.cjs/.mjs) helpers
├── references/           # Optional: Deep domain manuals loaded on demand (1 level deep)
└── templates/            # Optional: Starter boilerplate or JSON schemas
```

### Frontmatter Contract (`SKILL.md`)
Keep frontmatter universally compatible across all agents (avoid proprietary keys like `disable-model-invocation` or `disabled-environments`):

```yaml
---
name: kebab-case-skill-name
description: >-
  Third-person summary of WHAT the skill does (capabilities) and WHEN to activate it
  (explicit trigger phrases, file types, or user intents). Keep under 350 characters.
---
```

---

## 3. The 6 Laws of High-Performing Skills

1. **Concrete Recipes Over Vague Advice**:
   - Never write generic advice the LLM already knows (*"write clean code"*, *"make the UI modern"*). Provide exact commands, exact token values, and production-grade code patterns.
2. **Canonical Absolute Script Paths**:
   - Agents execute commands from the user's project directory, not the skill directory. Always write script invocations using the canonical path:
     `python "C:/Users/HP/.agents/skills/<skill-name>/scripts/helper.py"`
3. **Windows PowerShell + Cross-Platform Compatibility**:
   - Use `python` (not `python3` only), forward slashes `C:/Users/HP/...` inside quoted paths, and `$env:TEMP` or workspace-relative paths instead of Linux-only `/tmp/`.
4. **Progressive Disclosure**:
   - Keep `SKILL.md` focused on the **Execution Spine, Decision Tables, and Verification Gate**. Move bulky lookup tables (> 150 lines) into `references/<topic>.md` and link to them one level deep.
5. **Anti-Slop & Failure-Mode Guardrails**:
   - Explicitly list the top 3–5 mistakes the model makes without the skill (`❌ Never do X` → `✅ Instead do Y`).
6. **Mandatory Pre-Delivery Verification Gate**:
   - End every `SKILL.md` with a concrete verification checklist or validator script command so the agent proves its output before finishing.

---

## 4. Workflow for Creating or Upgrading a Skill

1. **Gather or Infer Requirements**: Purpose, trigger keywords, required scripts/references, and target scope (Global `C:\Users\HP\.agents\skills\` vs. Project `.agents/skills/`).
2. **Author `SKILL.md` & Supporting Files**: Follow the 6 Laws above.
3. **Sync Across All Installed Agents**:
   ```powershell
   powershell -ExecutionPolicy Bypass -File "C:\Users\HP\.agents\sync-skills.ps1"
   ```
4. **Verify**: Confirm the skill folder and `SKILL.md` frontmatter parse cleanly and all referenced files/scripts exist.
