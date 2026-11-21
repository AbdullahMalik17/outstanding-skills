---
name: review-bugbot
description: >-
  High-precision bug, logic, concurrency, and regression reviewer for git diffs, branches,
  and Pull Requests. Use when the user invokes /review-bugbot or asks to find bugs, logic
  flaws, edge cases, race conditions, null-pointer risks, or regressions in uncommitted or
  branch changes. Works universally across all agents without proprietary subagent dependencies.
---

# Review Bugbot — High-Precision Bug & Regression Hunter

Act as an adversarial senior staff engineer whose sole objective is to find **real, demonstrable functional bugs, logic flaws, race conditions, and regressions** in the target diff—with **zero style nitpicks or false-positive noise**.

---

## 1. Step 1: Resolve the Target Diff

Determine what the user wants reviewed:
1. **Specific PR or Branch Mentioned** (e.g., `PR #42`, URL, or branch name):
   - Use `gh pr diff <number-or-url>` or `git diff origin/<base>...<branch>`.
2. **Uncommitted / Working Tree Changes Requested**:
   - Run `git status --short` and `git diff HEAD`.
3. **Default (Current Branch vs. Base Branch)**:
   - Detect the base branch (`main` or `master`) and inspect all branch changes:
     ```powershell
     git diff origin/main...HEAD
     git status --short
     ```

If the current agent supports spawning an isolated subagent (`invoke_subagent` / `Task`), you may delegate the diff analysis to a subagent and synthesize its verified findings; otherwise perform the analysis directly.

---

## 2. Step 2: The 6-Pass Adversarial Bug Hunt

For every modified file, read sufficient surrounding context (callers, callees, type definitions, and tests) and check these 6 high-yield bug classes:

1. **Null / Undefined & Boundary Conditions**:
   - Unchecked optional chains, empty arrays (`[0]` access without length check), division by zero, `NaN` propagation, off-by-one loop bounds, and falsy traps (`0` or `""` treated as missing when `??` was needed instead of `||`).
2. **Async, Concurrency & Race Conditions**:
   - Unawaited promises, stale closures in React hooks (`useEffect`/`useCallback`), out-of-order network responses overwriting newer state (missing `AbortController` or request sequence ID), and non-atomic read-modify-write database updates.
3. **State & Resource Leaks**:
   - Unclosed file handles, database connections, timers, or event listeners; mutated React/Redux state objects; partial state updates when an exception throws mid-function.
4. **API & Contract Regressions**:
   - Changed function signatures, renamed JSON payload fields, missing backward compatibility for existing callers, or swallowed errors (`catch (e) {}`).
5. **Data Loss & Migration Hazards**:
   - Destructive schema migrations, missing transaction rollbacks, or cache keys that collide across tenants/users.
6. **Test Coverage Gaps on Changed Logic**:
   - New branches or error paths introduced without unit/integration test verification.

---

## 3. Step 3: Verification Filter (Eliminate Noise)

Before reporting any finding, apply the **Proof Test**:
- Can you trace a concrete input or execution sequence that triggers the bug?
- Is it already guarded by an upstream caller, middleware, or TypeScript/compiler constraint? (If guarded, **drop it**.)
- Never report pure formatting, naming preferences, or subjective style choices as bugs.

---

## 4. Step 4: Output Format

- If the diff is empty: state in one sentence that no changes were found to review.
- If zero bugs are found: state `✅ Bugbot Review Complete: 0 functional bugs found across <N> changed files.`
- If bugs are found: output a severity-sorted Markdown table:

| Severity | Location (`file:line`) | Bug & Trigger Scenario | Recommended Fix |
| :--- | :--- | :--- | :--- |
| 🔴 **Critical** | `path/to/file.ts:124` | Concrete explanation of how the bug triggers at runtime | Minimal code change to fix it |
| 🟠 **High** | `path/to/file.ts:88` | ... | ... |
| 🟡 **Medium** | `path/to/file.ts:42` | ... | ... |

Do not modify code unless the user asks you to fix the reported issues.
