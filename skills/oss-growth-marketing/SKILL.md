---
name: oss-growth-marketing
description: >-
  Audit an open-source project's live internet achievements and build a high-converting
  multi-channel launch and growth campaign (Show HN, X/Twitter, Reddit, LinkedIn, Product Hunt,
  YouTube demo scripts, regional/Urdu community outreach, and GitHub README conversion).
  Use when launching a new release or growing adoption for a developer tool or AI project.
---

# Open-Source Launch & Growth Marketing Engine (`oss-growth-marketing`)

Turn real engineering milestones into authentic, high-trust developer and everyday-user adoption across global and regional channels — with **zero hype, zero fabricated stats, and 100% verifiable proof**.

---

## 1. Execution Spine (4-Phase Campaign Engine)

### Phase 1: Live Internet Achievement & Signal Audit
Before writing a single line of marketing copy, gather verified public facts (using `agent-reach` or web search):
1. **GitHub Signals**: Stars, forks, releases, contributors, topics, recent commit velocity.
2. **Ecosystem Listings**: MCP directories (e.g., `mcpmarket.com`, Smithery, Glama), awesome-lists, package registries, blog mentions, Reddit/HN/X discussions.
3. **Verified Differentiators**: Extract concrete, provable numbers from the repo (e.g., `<10MB RAM`, `<1s cold start`, single Go binary, Termux/Android ADB support, Urdu-first RTL UI).
4. **Gap & Opportunity List**: Identify missing directories, unsubmitted awesome-lists, and high-intent search queries where the project should appear.

### Phase 2: Positioning & Messaging Matrix
Define a crisp 3-layer positioning stack:
- **1-Line Hook (≤12 words)**: Concrete outcome + unfair advantage.
- **Developer Pitch (30s)**: Architecture, benchmarks, zero-dependency install, extensibility (MCP + `SKILL.md`).
- **Everyday-User Pitch (30s)**: How it makes daily life easier (automating messages, reminders, research, Android phone tasks — even on an old phone or $10 SBC, in English or Urdu).

### Phase 3: Multi-Channel Launch Kit
Produce ready-to-publish, platform-native assets (never copy-paste the exact same text across platforms):

| Channel | Format & Tone | Required Elements |
| :--- | :--- | :--- |
| **Show HN (Hacker News)** | Technical, humble, zero marketing fluff | Title `Show HN: <Name> – <concrete fact>`, first comment explaining *why* you built it, architecture tradeoffs, benchmark methodology, and invite critique. |
| **X / Twitter Thread** | Punchy 6–8 tweet narrative with visual hooks | Tweet 1: bold verified stat + problem; Tweets 2–5: live demo/architecture/everyday-life use cases; Tweet 6: 1-line install command + GitHub link. |
| **Reddit (`r/LocalLLaMA`, `r/golang`, `r/selfhosted`)** | Community-specific framing | Tailor each post: local LLM/Ollama efficiency for `r/LocalLLaMA`, Go concurrency/memory pools for `r/golang`, Docker/SBC self-hosting for `r/selfhosted`. |
| **LinkedIn** | Founder/builder story | Problem origin, engineering lessons, real impact (accessibility, Urdu/RTL, edge hardware), clean CTA. |
| **Product Hunt** | Crisp product showcase | Tagline (≤60 chars), short description (≤260 chars), Maker's first comment, 5 gallery slide briefs. |
| **60-Second Demo Script** | Visual beat-by-beat storyboard | 0–10s hook, 10–30s 1-line install + live agent run, 30–50s everyday-life/ADB/Urdu showcase, 50–60s GitHub star CTA. |
| **Regional / Urdu Tech Community** | Authentic Roman Urdu + Urdu script | Tailored posts for Pakistani/South Asian dev communities, universities, WhatsApp/Discord groups, and YouTube Shorts. |

### Phase 4: GitHub & Website Conversion Polish
Audit the top fold of `README.md` and the marketing website:
- Clear value proposition visible in <3 seconds.
- Copy-pasteable 1-line install command (`curl` / `irm`) above the fold.
- Concrete benchmark comparison table (e.g., Go binary vs Node/Python gateways).
- Clear "Quick Start for Everyday Users" alongside "Developer & MCP Docs".
- High-signal GitHub topics, social preview banner (pair with `banner-design`), and Schema.org JSON-LD (pair with `seo`).

---

## 2. Anti-Slop Guardrails

- ❌ **Never invent fake star counts, fake testimonials, or unverified benchmarks.** ✅ Cite only verified metrics from the codebase or live search, and mark placeholders explicitly as `[INSERT CURRENT COUNT]`.
- ❌ **Never use hollow AI buzzwords** (*"revolutionary game-changing paradigm shift"*). ✅ Lead with measurable facts (`<10MB RAM`, `<1s boot`, single binary, zero runtime dependencies).
- ❌ **Never cross-post identical spam across subreddits.** ✅ Tailor every post to the subreddit's culture and rules.

---

## 3. Mandatory Pre-Delivery Verification Gate

- [ ] Every metric and achievement cited is backed by the codebase or live web audit (zero fabricated claims).
- [ ] All 7 launch channels have native, ready-to-post copy with exact titles, CTAs, and visual prompts.
- [ ] Both Global Developer and Everyday User / Urdu-first audiences are explicitly addressed.
- [ ] Actionable 14-day launch calendar is included so the founder can execute step by step.
