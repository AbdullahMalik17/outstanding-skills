---
name: split-to-prs
description: >-
  Split a large branch, dirty working tree, or multi-feature diff into small, atomic,
  reviewer-aligned Pull Requests with non-destructive backup snapshots. Use when the user
  asks to split a large PR, break up uncommitted or committed changes into stacked or
  independent PRs, or organize changes by CODEOWNERS / architectural layers.
---

# Split to PRs — Atomic, Reviewer-Aligned PR Decomposition

Turn a large, tangled branch or dirty working tree into clean, reviewable Pull Requests without losing a single line of work.

---

## 1. Hard Safety Rules

1. **Approval Gate First**: Never create branches, rewrite commits, push, or open PRs until the user approves the proposed split plan.
2. **Zero Destructive Git Commands**: Never run `git reset --hard`, `git clean -fdx`, force-push, or delete branches without explicit user confirmation.
3. **Mandatory Recoverable Snapshot**: Always create a non-destructive `refs/backup/pre-split-*` git ref before moving hunks or switching branches.
4. **Surgical Staging Only**: Stage explicit file paths (`git add <file1> <file2>`); never run blind `git add .` or `git add -A`.

---

## 2. Step-by-Step Workflow

### Step 1: Inspect Diff & Ownership Boundaries
1. Compare current state (staged, unstaged, and branch commits) against the repository's base branch (`main` / `master`):
   ```powershell
   git status --short
   git diff --stat origin/main
   ```
2. Check for `CODEOWNERS` or directory boundaries so slices align with reviewer teams and architectural layers (e.g., `schema/migrations` → `backend/api` → `frontend/ui` → `tests`).

### Step 2: Propose the Split Plan
Present a concise table + Mermaid dependency graph showing:
- **Independent PRs** (preferred default — branched directly off `origin/main` so they can merge in any order).
- **Stacked PRs** (used only when Slice B genuinely depends on code introduced in Slice A; order foundational slices first).
- Exact files belonging to each slice.

Ask the user: *"Does this PR split plan look right before I create the branches and PRs?"*

### Step 3: Create a Non-Destructive Backup Snapshot (Cross-Platform)

Before switching branches, save the exact working-tree state into `refs/backup/` without altering the working tree:

**PowerShell (Windows)**:
```powershell
$sha = git stash create "pre-split-backup"
if ($sha) {
  $ts = [int][double]::Parse((Get-Date -UFormat %s))
  git update-ref "refs/backup/pre-split-$ts" $sha
  Write-Output "Saved backup ref: refs/backup/pre-split-$ts ($sha)"
}
```

**Bash (macOS / Linux / WSL)**:
```bash
SHA=$(git stash create "pre-split-backup")
if [ -n "$SHA" ]; then
  git update-ref "refs/backup/pre-split-$(date +%s)" "$SHA"
fi
```

### Step 4: Execute Slices & Open PRs
For each approved slice:
1. Create a clean branch from the slice's base (`origin/main` for independent PRs, or the parent slice branch for stacked PRs):
   ```powershell
   git switch -c feat/<slice-name> <base-branch>
   ```
2. Checkout/stage only the files for this slice, run the scoped lint/test check, commit with a conventional commit message, push, and create the PR via `gh pr create --base <base-branch> --title "<title>" --body "<summary>"`.
3. Report all created PR URLs and remind the user that the backup ref is preserved under `refs/backup/`.
