---
name: seo
description: >-
  Deterministic, LLM-first SEO, GEO (AI Search), AEO, Core Web Vitals, Schema.org JSON-LD,
  E-E-A-T, and GitHub repository discoverability audits backed by 89 Python analysis scripts
  and 16 specialized sub-skills. Use when the user asks to perform an SEO analysis, run an
  SEO audit, check technical SEO, validate JSON-LD schema, check llms.txt/robots.txt, optimize
  Core Web Vitals (LCP/INP/CLS), or audit a GitHub repository's SEO.
---

# SEO — Deterministic & LLM-First Search, GEO, AEO & GitHub Audit Suite

Comprehensive SEO and AI-search (GEO/AEO) engineering suite backed by **16 specialized sub-skills**, **7 specialist agent personas**, and **89 Python verification scripts** located in `C:/Users/HP/.agents/skills/seo/scripts/`.

---

## 1. Deterministic Trigger Mapping & Mandatory Deliverables

- Generic requests like *"perform SEO analysis on `<url>`"* or *"audit `<url>`"* map to a **Single-URL Full Audit** ([resources/skills/seo-page.md](resources/skills/seo-page.md) + [resources/skills/seo-audit.md](resources/skills/seo-audit.md)).
- For every full or page audit, **always create and populate two markdown deliverables** in the working directory (or artifacts folder):
  1. `FULL-AUDIT-REPORT.md` — Evidence-backed findings (`Finding`, `Evidence`, `Impact`, `Fix`, `Confidence: Confirmed | Likely | Hypothesis`).
  2. `ACTION-PLAN.md` — Prioritized remediation roadmap ordered by **Impact × Implementation Ease**.
- When `generate_report.py` is run, also provide the path to the interactive `SEO-REPORT.html` dashboard.

### Sub-Skill Routing Table
| Command / Intent | Sub-Skill File | Focus |
| :--- | :--- | :--- |
| `seo audit <url>` | [resources/skills/seo-audit.md](resources/skills/seo-audit.md) | Full multi-dimension site audit & weighted score |
| `seo page <url>` | [resources/skills/seo-page.md](resources/skills/seo-page.md) | Deep single-URL on-page, technical & schema analysis |
| `seo technical <url>` | [resources/skills/seo-technical.md](resources/skills/seo-technical.md) | Crawlability, indexability, redirects, headers, CWV |
| `seo content <url>` | [resources/skills/seo-content.md](resources/skills/seo-content.md) | E-E-A-T signals, readability, intent alignment |
| `seo schema <url>` | [resources/skills/seo-schema.md](resources/skills/seo-schema.md) | JSON-LD detection, validation & template generation |
| `seo sitemap <url>` | [resources/skills/seo-sitemap.md](resources/skills/seo-sitemap.md) | XML sitemap validation & orphan page discovery |
| `seo images <url>` | [resources/skills/seo-images.md](resources/skills/seo-images.md) | Alt text, next-gen formats, dimensions, LCP weight |
| `seo geo <url>` | [resources/skills/seo-geo.md](resources/skills/seo-geo.md) | Generative Engine Optimization (`llms.txt`, AI crawlers, citation readiness) |
| `seo aeo <url>` | [resources/skills/seo-aeo.md](resources/skills/seo-aeo.md) | Answer Engine Optimization (featured snippets, PAA, answer blocks) |
| `seo programmatic <url>` | [resources/skills/seo-programmatic.md](resources/skills/seo-programmatic.md) | Programmatic page quality gates & thin-content safeguards |
| `seo competitors <url>` | [resources/skills/seo-competitor-pages.md](resources/skills/seo-competitor-pages.md) | Comparison / alternatives matrix & gap analysis |
| `seo hreflang <url>` | [resources/skills/seo-hreflang.md](resources/skills/seo-hreflang.md) | International SEO & reciprocal `hreflang` validation |
| `seo links <url>` | [resources/skills/seo-links.md](resources/skills/seo-links.md) | Internal link graph, anchor text & broken links |
| `seo article <url>` | [resources/skills/seo-article.md](resources/skills/seo-article.md) | Article extraction & keyword/entity optimization |
| `seo plan <url>` | [resources/skills/seo-plan.md](resources/skills/seo-plan.md) | Industry-tailored strategic roadmap (`resources/templates/*.md`) |
| `seo github <owner/repo>` | [resources/skills/seo-github.md](resources/skills/seo-github.md) | GitHub repository discoverability, README lint, topics & community health |

---

## 2. Evidence Collection Pipeline (Windows & Cross-Platform Safe)

Always use `python "C:/Users/HP/.agents/skills/seo/scripts/..."` and store temporary HTML files in `./page-cache.html` (never hardcode Linux-only `/tmp/` on Windows):

```powershell
# 1. Fetch & parse raw HTML into structured JSON evidence
python "C:/Users/HP/.agents/skills/seo/scripts/fetch_page.py" "<url>" --output "./page-cache.html"
python "C:/Users/HP/.agents/skills/seo/scripts/parse_html.py" "./page-cache.html" --url "<url>" --json

# 2. Core Technical, AI Search (GEO) & CWV Baseline Checks
python "C:/Users/HP/.agents/skills/seo/scripts/robots_checker.py" "<url>"
python "C:/Users/HP/.agents/skills/seo/scripts/llms_txt_checker.py" "<url>"
python "C:/Users/HP/.agents/skills/seo/scripts/pagespeed.py" "<url>" --strategy mobile
python "C:/Users/HP/.agents/skills/seo/scripts/security_headers.py" "<url>"
python "C:/Users/HP/.agents/skills/seo/scripts/redirect_checker.py" "<url>"
python "C:/Users/HP/.agents/skills/seo/scripts/social_meta.py" "<url>"
python "C:/Users/HP/.agents/skills/seo/scripts/broken_links.py" "<url>" --workers 5
python "C:/Users/HP/.agents/skills/seo/scripts/internal_links.py" "<url>" --depth 1 --max-pages 20
python "C:/Users/HP/.agents/skills/seo/scripts/readability.py" "./page-cache.html" --json
python "C:/Users/HP/.agents/skills/seo/scripts/eeat_signal_checker.py" "./page-cache.html" --url "<url>" --json

# 3. Generate Self-Contained Interactive HTML Report
python "C:/Users/HP/.agents/skills/seo/scripts/generate_report.py" "<url>" --output "SEO-REPORT.html"
```

### GitHub Repository SEO Audit Commands
```powershell
python "C:/Users/HP/.agents/skills/seo/scripts/github_repo_audit.py" --repo "<owner/repo>" --provider auto --json
python "C:/Users/HP/.agents/skills/seo/scripts/github_readme_lint.py" "README.md" --json
python "C:/Users/HP/.agents/skills/seo/scripts/github_community_health.py" --repo "<owner/repo>" --provider auto --json
python "C:/Users/HP/.agents/skills/seo/scripts/github_seo_report.py" --repo "<owner/repo>" --provider auto --markdown "GITHUB-SEO-REPORT.md" --action-plan "GITHUB-ACTION-PLAN.md" --json
```

---

## 3. Scoring Rubric & Non-Negotiable SEO Rules

### Default Full-Audit Weights
| Category | Weight | Reference Rubric |
| :--- | :---: | :--- |
| **Technical SEO** | `25%` | [resources/agents/seo-technical.md](resources/agents/seo-technical.md) |
| **Content Quality & E-E-A-T** | `20%` | [resources/references/eeat-framework.md](resources/references/eeat-framework.md) |
| **On-Page SEO** | `15%` | [resources/references/quality-gates.md](resources/references/quality-gates.md) |
| **Schema / Structured Data** | `15%` | [resources/references/schema-types.md](resources/references/schema-types.md) |
| **Performance (Core Web Vitals)** | `10%` | [resources/references/cwv-thresholds.md](resources/references/cwv-thresholds.md) |
| **Image Optimization** | `10%` | [resources/skills/seo-images.md](resources/skills/seo-images.md) |
| **AI Search Readiness (GEO)** | `5%` | [resources/skills/seo-geo.md](resources/skills/seo-geo.md) |

### Critical Technical Rules (2025–2026 Standards)
1. **INP Only (Never FID)**: First Input Delay (FID) was retired in September 2024. Always measure and report **INP (Interaction to Next Paint)** (`Good <= 200ms`, `Poor > 500ms`).
2. **Restricted/Deprecated Schemas**:
   - **Never recommend `HowTo` schema** (deprecated by Google).
   - **Never recommend `FAQPage` schema** for commercial/SaaS sites (restricted to authoritative government and healthcare domains).
   - Always output **JSON-LD** (`<script type="application/ld+json">`), never Microdata or RDFa.
3. **AI Crawler & GEO Governance**: Check `robots.txt` rules for `GPTBot`, `OAI-SearchBot`, `ClaudeBot`, `PerplexityBot`, `Google-Extended`, and `Applebot-Extended`, plus presence of `/llms.txt`.
4. **Verify Before Reporting**: Run `python "C:/Users/HP/.agents/skills/seo/scripts/finding_verifier.py" --findings-json <raw.json> --json` and apply [resources/references/llm-audit-rubric.md](resources/references/llm-audit-rubric.md) so every finding cites concrete DOM/HTTP evidence.
