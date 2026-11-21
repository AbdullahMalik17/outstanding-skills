---
name: create-hook
description: >-
  Create deterministic lifecycle hooks (pre/post tool execution, shell command guards,
  auto-formatters on file edit, and Git pre-commit/pre-push hooks) across Antigravity/Gemini,
  Claude Code, Cursor, and Git. Use when the user asks to create a hook, write hooks.json,
  gate risky shell commands, or run automatic checks after file edits.
---

# Create Hook — Cross-Agent Lifecycle & Git Hook Engineer

Automate deterministic checks, formatting, and safety guardrails around agent events and Git workflows on **Windows PowerShell** and **macOS/Linux Bash**.

---

## 1. Hook Systems by Target Platform

| Target Platform | Config File Location | Common Hook Events |
| :--- | :--- | :--- |
| **Antigravity / Gemini** | `<repo>/.agents/hooks.json` or `~/.gemini/config/hooks.json` | Lifecycle pre/post tool execution & session hooks |
| **Cursor** | `<repo>/.cursor/hooks.json` or `~/.cursor/hooks.json` | `beforeShellExecution`, `afterFileEdit`, `preToolUse`, `postToolUse`, `stop` |
| **Claude Code** | `<repo>/.claude/settings.json` or `~/.claude/settings.json` (`"hooks"` key) | `PreToolUse`, `PostToolUse`, `Notification`, `Stop` |
| **Git (Universal across all agents)** | `<repo>/.git/hooks/pre-commit`, `pre-push`, `commit-msg` (or `.husky/`) | Pre-commit lint/typecheck/secret scan, commit message format, pre-push test gate |

---

## 2. Windows & Cross-Platform Hook Authoring Rules

1. **Never Assume `jq` or `/bin/bash` Exists on Windows**:
   - On Windows machines, write hook scripts in **Node.js (`.mjs` / `.cjs`)**, **Python (`python`)**, or **PowerShell (`pwsh` / `powershell`)** so JSON parsing (`JSON.parse` / `json.loads`) is 100% native and never fails due to missing `jq`.
2. **Keep `afterFileEdit` / `PostToolUse` Hooks Under `500ms`**:
   - Hooks that run on every file edit must only format or lint the **single modified file**—never run a full-repo build on every edit.
3. **Fail Open vs. Fail Closed**:
   - Use `failClosed: true` (or exit code `2`) **only** for security/destructive-command guards (`rm -rf`, `DROP TABLE`, production credential exposure).
   - Default formatting and telemetry hooks to fail open (`exit 0`) so a minor script glitch never locks up the agent session.

---

## 3. Ready-to-Use Cross-Platform Hook Examples

### Example A: Cross-Platform Node.js Shell Guard (`.agents/hooks/guard-shell.mjs`)
Works identically on Windows, macOS, and Linux without `jq` or `bash`:

```javascript
#!/usr/bin/env node
import fs from "node:fs";

const raw = fs.readFileSync(0, "utf8").trim();
const payload = raw ? JSON.parse(raw) : {};
const cmd = String(payload.command || payload.tool_input?.command || "");

const RISKY_PATTERNS = [
  /\bgit\s+reset\s+--hard\b/i,
  /\bgit\s+push\s+.*--force\b/i,
  /\brm\s+-rf\s+\/(\s|$)/i,
  /\bdrop\s+(table|database)\b/i,
];

if (RISKY_PATTERNS.some((rx) => rx.test(cmd))) {
  process.stdout.write(
    JSON.stringify({
      permission: "ask",
      user_message: `Destructive command detected: "${cmd}". Approve before running.`,
      agent_message: "Hook flagged this command as potentially destructive.",
    })
  );
  process.exit(0);
}

process.stdout.write(JSON.stringify({ permission: "allow" }));
```

### Example B: Hook Config (`hooks.json`)
```json
{
  "version": 1,
  "hooks": {
    "beforeShellExecution": [
      {
        "command": "node .agents/hooks/guard-shell.mjs",
        "matcher": "git reset|git push|rm -rf|drop ",
        "failClosed": true
      }
    ]
  }
}
```

---

## 4. Verification Checklist

- [ ] Verified the runtime (`node` or `python`) is on `PATH`.
- [ ] Tested the hook script directly by piping a sample JSON payload into `stdin`:
      `echo '{"command":"git reset --hard"}' | node .agents/hooks/guard-shell.mjs`
- [ ] Preserved any existing entries when updating `hooks.json` or `settings.json`.
