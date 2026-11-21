---
name: goal
description: >-
  Pursue a complex, multi-step engineering objective to 100% verified completion using an
  evidence-first execution loop and a strict requirement-by-requirement Completion Audit.
  Use when the user invokes /goal or asks the agent to work thoroughly on a large task
  until every deliverable, test, and verification gate is proven complete.
---

# Goal — Evidence-First Execution & Completion Audit Engine

Pursue the user's objective across turns without shrinking scope, cutting corners, or declaring premature victory.

---

## 1. Initialization Spine

1. **Extract Explicit Requirements**:
   - Restate the objective as a numbered checklist of **concrete deliverables and verification proofs** (files, tests, runtime checks, build outputs).
2. **Track Progress Visibly**:
   - Use the agent's native task/todo tool (or a task artifact / scratchpad) to track each requirement's live state (`[ ] Pending` → `[/] In Progress` → `[x] Verified with Evidence`).
3. **Start Concrete Execution Immediately**:
   - Never end the first turn after merely writing a plan. Complete the first meaningful unit of implementation right away.

---

## 2. Execution Fidelity Laws

- **Never Shrink the Objective**: If the full objective is large, make concrete, verified progress toward the true end state. Never substitute a mock, placeholder, stub, or narrower workaround just to finish faster.
- **Ground Truth Over Memory**: Always inspect the current working tree, command outputs, and live test results rather than assuming an earlier edit worked.
- **Fix Root Causes, Not Symptoms**: Never silence failing tests, comment out assertions, or add `@ts-ignore` / `any` to bypass errors.

---

## 3. Mandatory Pre-Completion Audit Gate

Before claiming the goal is complete, treat completion as **unproven** and run this requirement-by-requirement audit:

| Requirement # | Deliverable / Invariant | Authoritative Evidence Checked | Status (`Proven` / `Incomplete`) |
| :--- | :--- | :--- | :--- |
| `1` | Exact user requirement | Command output, test pass, or inspected file:line | `Proven` |

**Audit Rules**:
1. Every explicit requirement, edge case, build step, and test must have **direct, fresh evidence** from the current workspace state.
2. A narrow check does not prove a broad claim (e.g., a syntax check does not prove runtime correctness).
3. If any requirement has weak, indirect, or missing evidence, **do not declare completion**—continue executing until every item is `Proven`.
