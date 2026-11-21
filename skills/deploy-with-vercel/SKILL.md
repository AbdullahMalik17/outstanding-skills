---
name: deploy-with-vercel
description: >-
  Link and deploy the current project to Vercel using either the Vercel CLI (npx vercel)
  or Vercel MCP tools, with pre-deploy build verification, environment variable checks,
  and live deployment status tracking. Use when the user asks to deploy to Vercel, publish
  a preview or production build on Vercel, or debug a failing Vercel deployment.
---

# Deploy with Vercel — Universal CLI & MCP Deployment Pipeline

Deploy any web application or API to Vercel reliably using either the **Vercel CLI** or **Vercel MCP tools**, with pre-flight build checks and secret safety.

---

## 1. Pre-Flight Safety & Build Verification

Before triggering a remote deployment:
1. **Check Git & Working Tree State**:
   - Run `git status --short`. If uncommitted changes exist and deploying via Git integration, ask whether to commit/push them or deploy the local working tree via `vercel` CLI.
2. **Never Leak Secrets**:
   - Never print `.env` values in chat or commit `.env*` files to git.
3. **Verify Local Build (Recommended)**:
   - Run a quick typecheck/build (`npm run build` / `pnpm build`) if recent code changes have not been verified yet, so broken builds are caught in seconds locally rather than waiting on remote queues.

---

## 2. Deployment Execution Paths

Choose the path matching the tools available in the current session:

### Path A: Vercel CLI (Universal across all agents & local repos)
```powershell
# 1. Check Vercel CLI & authentication status
npx vercel whoami

# 2. Link project (if .vercel/project.json does not exist yet)
npx vercel link --yes

# 3. Deploy a Preview build
npx vercel deploy

# 4. Deploy to Production (when requested by user)
npx vercel deploy --prod
```
- If `npx vercel whoami` reports not logged in, run `npx vercel login` and wait for the user to complete browser authentication.
- If a build fails on Vercel, inspect the logs immediately with `npx vercel inspect <deployment-url> --logs`.

### Path B: Vercel MCP Server (When mounted in the current agent)
1. Verify authentication and resolve the project/team context (`get_project` / `list_projects` / `get_git_deployment_context`).
2. Create or link the project if not yet linked, selecting the user's preferred team.
3. Trigger the deployment and poll its status until it reaches a terminal state (`READY`, `ERROR`, or `CANCELED`).

---

## 3. Post-Deployment Reporting

Always conclude with a clear summary containing:
- **Project Name & Environment** (`Preview` or `Production`)
- **Live Deployment URL** (as a clickable link)
- **Build Status** (`Ready` or `Failed` — if failed, include the root-cause build error and offer to fix and redeploy)
