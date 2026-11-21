---
name: review
description: >-
  Comprehensive code review router supporting Deep Bug & Logic Review (/review-bugbot),
  Security Vulnerability Audit (/review-security), or a Combined Full Review across local
  uncommitted changes, current branch diffs, or GitHub Pull Requests. Use when the user asks
  to review code, review a PR, check for bugs, or audit changes before merging.
---

# Code Review Router — Bug, Logic & Security Audit

Route code review requests to the right specialized review methodology across **any** coding agent.

---

## 1. Choose Review Mode

If the user specified a focus (e.g., *"check for bugs"* or *"security review"*), run that mode immediately. If the user simply asked to `/review` or *"review my changes"*, either run **Mode 3 (Combined Full Review)** directly or ask a single concise choice question:

1. **Bug & Logic Review (`review-bugbot`)** — Read [C:/Users/HP/.agents/skills/review-bugbot/SKILL.md](../review-bugbot/SKILL.md) to hunt for runtime bugs, race conditions, null/edge cases, state corruption, and regressions.
2. **Security Audit (`review-security`)** — Read [C:/Users/HP/.agents/skills/review-security/SKILL.md](../review-security/SKILL.md) to audit for OWASP vulnerabilities, auth/authz bypasses, secret leaks, injection, and SSRF.
3. **Combined Full Review (Default for PRs)** — Run both the **Bug & Logic** pass and the **Security** pass in parallel (using subagents when available, or sequentially in-context) and merge findings into one unified severity-ranked table.

---

## 2. Unified Output Contract

Always present findings sorted by severity (`🔴 Critical` → `🟠 High` → `🟡 Medium` → `🟢 Low`) in this exact Markdown table:

| Severity | Category | Location (`file:line`) | Finding & Concrete Failure Scenario | Minimal Safe Fix |
| :--- | :--- | :--- | :--- | :--- |
| 🔴 **Critical** | `Bug` / `Security` | `src/auth/session.ts:48` | Exact failure condition and impact | Specific code fix |

Do **not** modify files automatically during a review unless the user explicitly asks you to apply the fixes.
