---
name: loop
description: >-
  Run a prompt, health check, CI monitor, or skill on a recurring interval (e.g. /loop 5m
  check deploy status) or self-paced event cadence. Use when the user invokes /loop or asks
  to repeatedly poll, monitor, or run a task on a timer inside the current session.
---

# Loop — Recurring Task & Event-Driven Cadence Runner

Execute a prompt, verification check, or workflow repeatedly on a fixed schedule (`30s`, `5m`, `1h`) or dynamic self-paced interval.

---

## 1. Parse the Schedule & Objective

Accept `/loop [interval] <prompt>` or natural requests like *"check PR checks every 5m"*:
- **Fixed Interval**: `30s`, `5m`, `15m`, `1h` → run immediately once, then repeat on the requested interval.
- **Dynamic / Self-Paced** (no interval specified): run immediately once, then choose the next wait duration based on what is being monitored (e.g., `60s` while a build is active, `10m` when idle).

---

## 2. Choose the Native Execution Mechanism

Pick the cleanest scheduling mechanism supported by your current agent environment:

### Option A: Native Agent Scheduler Tool (Preferred in Antigravity / Gemini)
If the `schedule` tool is available in your tool declarations:
1. Execute the requested task once immediately in the current turn.
2. Call `schedule` with `DurationSeconds` (one-shot dynamic wake) or `CronExpression` (recurring fixed schedule) and a clear `Prompt` describing what to check on wake.
3. Stop calling tools at the end of the turn so the system wakes you automatically when the timer fires.

### Option B: Background Shell Loop (Claude Code, Codex, Cursor, Copilot, Qoder)
If no native `schedule` tool exists, use a background shell loop adapted to the host OS shell:

**Windows PowerShell**:
```powershell
while ($true) {
  Start-Sleep -Seconds <seconds>
  Write-Output "AGENT_LOOP_TICK: <task summary>"
}
```

**macOS / Linux / WSL Bash**:
```bash
while true; do
  sleep <seconds>
  echo "AGENT_LOOP_TICK: <task summary>"
done
```

---

## 3. Operating Rules

1. **Deduplicate First**: Check running background tasks/terminals before starting a new loop so duplicate timers are never armed.
2. **Run Immediately on Start**: Always perform the first check immediately when arming the loop, then report:
   - What the first pass found
   - The interval / next wake time
   - How to stop the loop (`kill` task / cancel schedule)
3. **Concise Delta Reporting**: On subsequent ticks, report only **what changed** since the previous tick.
4. **Clean Shutdown**: Stop the loop immediately when the terminal condition is reached (e.g., deployment finished, CI passed) or when the user asks to stop.
