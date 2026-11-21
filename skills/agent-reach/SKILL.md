---
name: agent-reach
description: >-
  Multi-platform internet research and content retrieval router across 16 platforms
  (Web Search/Exa, Jina Reader, GitHub, YouTube, Reddit, X/Twitter, LinkedIn, Bilibili,
  XiaoHongShu, V2EX, Xiaoyuzhou Podcast, Xueqiu Stocks, Facebook, Instagram, Boss Zhipin, RSS).
  MUST USE when the user asks to research a topic across the web/social platforms, check
  community discussions/reviews, or read content from any of these 16 platforms (English or Chinese:
  调研 / 搜索 / 查一下 / 看看大家怎么评价). Read-only retrieval only; not for posting or liking.
metadata:
  homepage: https://github.com/Panniantong/Agent-Reach
---

# Agent Reach — 16-Platform Internet Research Router

Unified multi-backend router (`OpenCLI`, platform CLIs, Jina Reader, Exa, `gh`, `yt-dlp`) for retrieving real-time information across 16 platforms.

---

## 1. Standing Rules (Every Session)

1. **Resolve the `agent-reach` Runner First**:
   - Run `agent-reach doctor --json`. If `agent-reach` is not on the default `PATH`, run `conda run -n dl agent-reach doctor --json` or `"C:/Users/HP/.agent-reach-venv/Scripts/agent-reach.exe" doctor --json`.
2. **Health-Check Login-Backed Platforms Before Querying**:
   - For platforms requiring sessions (`X/Twitter`, `Reddit`, `XiaoHongShu`, `Bilibili`, `LinkedIn`, `Facebook`, `Instagram`, `Boss Zhipin`), inspect `active_backend` from `doctor --json` and follow the exact command group in `references/*.md`.
3. **Never Pollute the User's Project Workspace**:
   - Write temporary transcripts/subtitles to `$env:TEMP` on Windows (or `/tmp` on Linux/macOS) and persistent state to `~/.agent-reach/`.
4. **Synthesize Multi-Platform Perspectives**:
   - For deep research tasks, combine **Web/Exa Search** + **GitHub (`gh`)** + **Reddit / X (English discussions)** + **XiaoHongShu / Bilibili / V2EX (Chinese scenarios)** in parallel, then synthesize with source links.

---

## 2. Platform Routing Table

| User Intent / Platform | Category | Reference Runbook |
| :--- | :--- | :--- |
| **Web search & semantic discovery (Exa)** | `search` | [references/search.md](references/search.md) |
| **Reddit, X/Twitter, XiaoHongShu, Bilibili, V2EX, FB, IG** | `social` | [references/social.md](references/social.md) |
| **LinkedIn, Boss Zhipin, Job market research** | `career` | [references/career.md](references/career.md) |
| **GitHub repositories, issues, code search (`gh`)** | `dev` | [references/dev.md](references/dev.md) |
| **Any Web URL, article extraction (Jina Reader), RSS** | `web` | [references/web.md](references/web.md) |
| **YouTube, Bilibili, Xiaoyuzhou podcast transcripts** | `video` | [references/video.md](references/video.md) |
| **Stock quotes, market sentiment, Xueqiu (雪球)** | `finance` | [references/finance.md](references/finance.md) |

---

## 3. Zero-Config Fast Commands (Works Immediately)

```powershell
# 1. Exa AI Semantic Web Search (via mcporter)
mcporter call exa.web_search_exa query="your search query" numResults=5

# 2. Clean Markdown Extraction from Any URL (Jina Reader)
curl.exe -s "https://r.jina.ai/https://example.com/article"

# 3. GitHub Repository & Code Discovery
gh search repos "query" --sort stars --limit 10
gh search code "query" --limit 10

# 4. YouTube Subtitle / Transcript Extraction (Windows-safe temp path)
yt-dlp --write-sub --write-auto-sub --skip-download -o "$env:TEMP/%(id)s" "<YOUTUBE_URL>"

# 5. V2EX Hot Tech Discussions
curl.exe -s "https://www.v2ex.com/api/topics/hot.json" -H "User-Agent: agent-reach/1.0"

# 6. Bilibili Video Search (No login required)
bili search "query" --type video -n 5
```

---

## 4. Authenticated Platform Commands (Use After `doctor --json`)

```powershell
# X / Twitter Search (requires TWITTER_AUTH_TOKEN & TWITTER_CT0 in child env; never echo tokens)
twitter search "query" -n 10

# Reddit Search (OpenCLI desktop session or rdt-cli)
opencli reddit search "query" -f yaml
rdt search "query" --limit 10

# XiaoHongShu (RedNote) Search via existing Chrome session
opencli xiaohongshu search "query" -f yaml

# Facebook / Instagram via OpenCLI
opencli facebook search "query" -f yaml
opencli instagram user USERNAME -f yaml
```

### Platform Safety Boundaries
- **X / Twitter**: Never print `TWITTER_AUTH_TOKEN` or `TWITTER_CT0` in terminal commands or logs.
- **XiaoHongShu**: Never automate login; only use an existing user-controlled browser session via `opencli` or manual cookie import.
- **Boss Zhipin**: Read [references/career.md](references/career.md) first. Always pause for visual user login confirmation on `http://localhost:9222`, verify via `agent-reach doctor`, and stop immediately on `ENVIRONMENT_RISK`.
