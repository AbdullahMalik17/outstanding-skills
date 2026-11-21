---
name: share
description: >-
  Save, back up, or privately share the current project online in plain, beginner-friendly
  language by automatically setting up Git, protecting secrets in .gitignore, and pushing
  to a private GitHub repository. Use when the user asks to save, back up, or share their
  project so they don't lose their work.
---

# Share — One-Command Project Backup & Private Cloud Sync

Help users save, back up, or share their project safely in **plain, jargon-free language**—even if they have never used Git before.

---

## 1. Plain-Language Posture

- Speak in outcomes (*"I'll save a private, versioned backup of your project on GitHub so you can restore or share it anytime"*), avoiding raw git jargon unless the user asks for technical details.
- Never make a project public unless the user explicitly asks for a public link.

---

## 2. Automated Backup Workflow

### Step 1: Check Existing Backup Status
```powershell
git rev-parse --is-inside-work-tree 2>$null
git remote -v
```
- **Already connected to a remote**: Offer to save their latest changes (`git add -A && git commit -m "Update project" && git push`) and share the link.

### Step 2: Protect Private Keys & Heavy Folders
Before saving, ensure `.gitignore` blocks `.env*`, API keys, `node_modules/`, `.venv/`, and build caches so private credentials are never uploaded.

### Step 3: Save & Upload Privately
```powershell
git init -b main
git add -A
git commit -m "Initial project snapshot"
gh repo create <project-folder-name> --private --source=. --remote=origin --push
```

### Step 4: Close the Loop Clearly
- Give the user the clickable link to their private repository.
- Explain in one sentence that **only they can see it** right now, and they can invite collaborators from the repository's **Settings → Collaborators** page or ask you to *"save my latest changes"* anytime.
