---
name: context7-mcp
description: >-
  Fetch up-to-date, version-accurate official documentation and code examples for libraries,
  SDKs, and frameworks (React 19, Next.js 15/16, Tailwind v4, Prisma, Supabase, Stripe,
  shadcn/ui, Zod, etc.) using Context7 MCP tools with automatic fallback to llms.txt and
  official docs search. Use whenever answering library setup questions, checking API signatures,
  or generating framework-specific code.
---

# Context7 MCP — Version-Accurate Library Documentation & Fallback Pipeline

Never rely on stale training weights for fast-moving frameworks (`Next.js`, `React`, `Tailwind CSS v4`, `shadcn/ui`, `Prisma`, `Supabase`, `AI SDK`, `Stripe`, etc.). Fetch current documentation before writing integration code.

---

## 1. Execution Workflow

### Step 1: Check for Context7 MCP Tools (`resolve-library-id` & `query-docs`)
If the Context7 MCP server is active in the current agent session:
1. **Resolve the Library ID**:
   Call `resolve-library-id` with:
   - `libraryName`: Exact package or framework name (e.g., `"next.js"`, `"tailwindcss"`, `"prisma"`).
   - `query`: Specific technical question to rank matching repositories.
2. **Pick the Best Match**:
   - Prefer official upstream IDs (e.g., `/vercel/next.js`, `/tailwindlabs/tailwindcss`).
   - Prefer version-pinned IDs when the user or `package.json` specifies a version (e.g., Next.js 15, React 19, Tailwind v4).
3. **Query One Concept Per Call (`query-docs`)**:
   - Call `query-docs` with `libraryId` and a **single focused concept** (e.g., `"App Router middleware matcher"`).
   - If the task spans multiple distinct topics (e.g., Auth + Caching + Server Actions), issue separate `query-docs` calls rather than one combined query.

---

## 2. Automatic Fallback Chain (When Context7 MCP Is Not Mounted)

If `resolve-library-id` / `query-docs` are not registered in the current agent environment, **do not fail or guess APIs from memory**. Execute this fallback chain in order:

1. **Inspect Local Project Types First**:
   - Check `package.json` for the exact installed version and inspect `node_modules/<pkg>/dist/*.d.ts` (or Python package docstrings) for ground-truth type signatures.
2. **Fetch Official `/llms.txt` or Documentation**:
   - Many modern libraries publish LLM-optimized docs directly (e.g., `https://ui.shadcn.com/llms.txt`, `https://tailwindcss.com/docs`, `https://nextjs.org/docs`). Use `search_web` or `curl.exe -s "https://r.jina.ai/<official-docs-url>"` to read the current specification.
3. **GitHub CLI Upstream Code/Docs Lookup**:
   - Run `gh search code "<API or hook name> repo:<owner/repo>" --limit 5` to verify exact current syntax.
