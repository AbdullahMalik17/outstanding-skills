---
name: new-repo
description: >-
  Initialize a Git repository, verify .gitignore and secret safety, create a new GitHub
  repository with the GitHub CLI (gh repo create), and push the initial branch. Use when
  a project has no remote repository yet and the user asks to create a new repo, push the
  project to GitHub, or set up version control for a new project.
---

# New Repo — Safe Git Initialization & GitHub Repository Creation

Initialize version control, protect secrets from accidental commits, create a remote repository via **GitHub CLI (`gh`)**, and push `main` in one clean workflow.

---

## 1. Step 1: Inspect Current Repository State

```powershell
git rev-parse --is-inside-work-tree 2>$null
git remote -v
```
- **If a remote already exists**: Stop and report the existing remote URL. Offer to commit and push to the existing remote instead—never overwrite or add a duplicate `origin` without explicit instructions.
- **If not a git repository yet**: Initialize with `git init -b main`.

---

## 2. Step 2: Mandatory Secret & `.gitignore` Gate

Before staging any files, inspect untracked files:
```powershell
git status --porcelain
```
Ensure `.gitignore` exists and excludes:
- Dependencies & build outputs: `node_modules/`, `.next/`, `dist/`, `build/`, `__pycache__/`, `.venv/`, `target/`
- Secrets & local env files: `.env`, `.env.*`, `*.pem`, `*.key`, `credentials.json`, `*.sqlite`
- OS & editor noise: `.DS_Store`, `Thumbs.db`

> **CRITICAL**: If any file looking like an API key, `.env`, or credential would be staged, add it to `.gitignore` first and warn the user. Never stage and push secrets.

---

## 3. Step 3: Commit, Create GitHub Repo & Push

1. **Create the initial commit** (if no commits exist yet):
   ```powershell
   git add -A
   git commit -m "chore: initial commit"
   ```
2. **Verify `gh` CLI authentication**:
   ```powershell
   gh auth status
   ```
   (If unauthenticated, guide the user through `gh auth login`.)
3. **Create the repository and push**:
   - Default to `--private` unless the user explicitly requested a `--public` repository.
   - Default the repository name to the current folder name (lowercase kebab-case).
   ```powershell
   gh repo create <repo-name> --private --source=. --remote=origin --push
   ```
4. **Report the clickable GitHub repository URL** and branch status (`main -> origin/main`).
