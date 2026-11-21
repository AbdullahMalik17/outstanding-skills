---
name: create-subagent
description: >-
  Create specialized custom subagents with isolated context windows, tailored system prompts,
  and explicit tool permissions across Claude Code (.claude/agents/), Antigravity/Gemini
  plugins, and Cursor (.cursor/agents/). Use when the user wants to create a new subagent,
  task-specific reviewer, debugger, researcher, or domain specialist agent.
---

# Create Subagent — Cross-Agent Specialist Designer

Design focused, high-agency subagents that run in isolated context windows to keep the main conversation fast and uncluttered.

---

## 1. Subagent Storage Locations Across Agents

| Agent Platform | User-Level Path (All Projects) | Project-Level Path (Shared in Git) |
| :--- | :--- | :--- |
| **Claude Code** | `C:\Users\HP\.claude\agents\<name>.md` | `<repo>/.claude/agents/<name>.md` |
| **Gemini / Antigravity** | `C:\Users\HP\.gemini\config\plugins\<plugin>\agents\<name>.md` | `<repo>/.agents/agents/<name>.md` |
| **Cursor** | `C:\Users\HP\.cursor\agents\<name>.md` | `<repo>/.cursor/agents/<name>.md` |

---

## 2. Universal Subagent File Format (`<name>.md`)

### For Claude Code & Cursor (`.claude/agents/<name>.md` / `.cursor/agents/<name>.md`)
```markdown
---
name: security-auditor
description: >-
  Proactively audits code changes and API routes for OWASP vulnerabilities, auth bypasses,
  and secret exposure. Use immediately after writing authentication, database, or API code.
---

You are a Principal Application Security Engineer.

## Operating Protocol
1. Inspect the git diff (`git diff HEAD` or `git diff origin/main...HEAD`) and read surrounding route/middleware files.
2. Check for broken access control (IDOR/BOLA), injection vectors, SSRF, hardcoded secrets, and missing input validation.
3. Verify whether upstream middleware already mitigates a suspected issue before reporting it.

## Output Contract
Return a severity-ranked Markdown table (`Severity | Location (file:line) | Exploit Scenario | Minimal Fix`).
```

### For Antigravity / Gemini (`agents/<name>.md`)
Include explicit `subagent: true`, `mainAgent: false`, and native `tools` grants in the frontmatter:
```markdown
---
name: security-auditor
description: >-
  Proactively audits code changes and API routes for OWASP vulnerabilities, auth bypasses,
  and secret exposure.
subagent: true
mainAgent: false
tools: [read_file, edit_file, write_file, run_command, manage_task, search_web]
---
```

---

## 3. Subagent Engineering Best Practices

1. **Single Responsibility**: Give each subagent one sharp job (e.g., `db-migration-verifier`, `ui-craft-critic`, `security-auditor`) rather than a vague generalist role.
2. **Action-Oriented Trigger Description**: Start `description` with what the subagent does and when the parent agent should delegate to it (*"Use proactively after..."*).
3. **Least-Privilege Tool Grants**: Give read-only reviewers/auditors read + terminal inspection tools; only grant file-write tools to implementation subagents.
4. **Structured Return Contract**: Specify the exact summary/table format the subagent must return so the parent agent gets a high-signal answer without raw log dumps.
