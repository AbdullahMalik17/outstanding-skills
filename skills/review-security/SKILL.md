---
name: review-security
description: >-
  Adversarial application security reviewer for git diffs, pull requests, and repositories.
  Use when the user invokes /review-security or asks for a security audit, vulnerability scan,
  OWASP Top 10 check, auth/authz review, or secret-leak inspection. Works universally across
  all agents without proprietary subagent dependencies.
---

# Review Security — Adversarial AppSec & OWASP Audit

Perform an evidence-driven security review focused on **exploitable vulnerabilities, broken access controls, secret exposure, and injection vectors** across uncommitted changes, branch diffs, or full repositories.

---

## 1. Step 1: Scope the Security Diff

1. **Specific PR / Branch**: Run `gh pr diff <pr>` or `git diff origin/main...<branch>`.
2. **Working Tree / Uncommitted**: Run `git diff HEAD` and `git status --short`.
3. **Default (Branch Changes)**: Run `git diff origin/main...HEAD`.

Always read the full function, route handler, middleware chain, and data model surrounding any changed security-sensitive code.

---

## 2. Step 2: 8-Point Security Audit Checklist

Inspect all changed and reachable code paths against these 8 high-risk categories:

1. **Broken Authentication & Authorization (IDOR / BOLA)**:
   - New or modified endpoints/mutations missing authentication middleware.
   - Resource lookups by ID (`findById(req.params.id)`) that fail to scope the query to the authenticated `userId` / `orgId` / `tenantId`.
2. **Hardcoded Secrets & Credential Exposure**:
   - API keys, JWT secrets, private keys, tokens, or connection strings committed in source, config files, client-side bundles (`NEXT_PUBLIC_*`, `VITE_*`), or logs.
3. **Injection Vectors (SQLi, Command Injection, XSS, Template Injection)**:
   - Raw string interpolation in SQL queries, shell commands (`exec`, `spawn(..., { shell: true })`), HTML sinks (`dangerouslySetInnerHTML`, `innerHTML`), or `eval`/`Function`.
4. **Server-Side Request Forgery (SSRF) & Open Redirects**:
   - User-controlled URLs passed to `fetch`/`axios`/`requests` without allowlist validation or private-IP (`127.0.0.1`, `169.254.169.254`, RFC1918) blocking.
   - Unvalidated `redirect_uri` or `next` query parameters.
5. **Path Traversal & Unsafe File Handling**:
   - User-supplied filenames joined into filesystem paths without `path.resolve` containment checks, or unrestricted file uploads missing MIME/extension validation.
6. **Cryptography, Session & Token Flaws**:
   - Weak hashing (`md5`/`sha1` for passwords), `Math.random()` used for security tokens, JWTs verified without algorithm pinning (`alg: none`), or cookies missing `HttpOnly`, `Secure`, and `SameSite`.
7. **Webhook & Third-Party Signature Verification**:
   - Incoming webhooks (Stripe, GitHub, Slack, Clerk) processed without constant-time HMAC signature verification (`timingSafeEqual`).
8. **AI / LLM Prompt Injection & Tool Boundaries**:
   - Untrusted external content passed into privileged agent prompts or shell/database tools without sanitization or sandboxing.

---

## 3. Step 3: Exploitability Filter & Output Contract

Only report findings with a **plausible attack path**. Do not pad the report with theoretical best-practice lectures if the vector is not reachable.

- If no vulnerabilities are found: output `✅ Security Review Complete: 0 exploitable security issues found across <N> changed files.`
- If vulnerabilities are found: output a severity-sorted table (`🔴 Critical` → `🟠 High` → `🟡 Medium` → `🟢 Low`):

| Severity | CWE / Category | Location (`file:line`) | Exploit Scenario & Impact | Remediation |
| :--- | :--- | :--- | :--- | :--- |
| 🔴 **Critical** | `IDOR / AuthZ` | `src/api/invoices.ts:62` | Any authenticated user can read another tenant's invoice by passing an arbitrary `invoiceId` | Scope query with `where: { id: invoiceId, orgId: session.orgId }` |

Do not apply code fixes automatically unless requested by the user.
