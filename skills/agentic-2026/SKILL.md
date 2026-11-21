---
name: agentic-2026
description: >-
  Upgrade AI agent engines, CLI assistants, and autonomous runtimes to late-2026 standards:
  MCP Streamable HTTP & dynamic tools, A2A agent delegation, smart multi-model cost routing,
  SSRF & prompt-injection defense, universal SKILL.md registries, and zero-friction everyday UX.
  Use when modernizing an AI agent architecture or adding 2026 agentic capabilities.
---

# 2026 Agentic Era Architecture Upgrade (`agentic-2026`)

Production architecture blueprint for upgrading an AI agent runtime (especially lightweight Go or TypeScript personal agent engines) to the late-2026 agentic standard: **safe by default, protocol-first, cost-intelligent, skill-extensible, and effortless for everyday users**.

---

## 1. The 5 Pillars of a 2026 Production Agent Runtime

### Pillar A: Defense-in-Depth Agent Security
Autonomous agents with web, shell, and file tools MUST enforce deterministic boundaries in code (never rely on system prompts alone):
1. **SSRF & Network Boundary Firewall** (before every outbound HTTP request in web/fetch/MCP tools):
   - Resolve target hostname to IPs (`net.LookupIP`) and reject:
     - Loopback (`127.0.0.0/8`, `::1`)
     - Private RFC1918 (`10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`)
     - Link-local & Cloud Metadata (`169.254.0.0/16`, `169.254.169.254`, `fe80::/10`)
     - CGNAT (`100.64.0.0/10`) and IPv6 ULA (`fc00::/7`)
     - Non-HTTP(S) schemes (`file://`, `gopher://`, `ftp://`)
   - Allow explicit localhost opt-in ONLY via a dedicated config flag (e.g., for local Ollama/vLLM endpoints).
2. **Prompt-Injection Structural Guard**:
   - Wrap all untrusted external content (web pages, tool outputs, incoming emails/messages, MCP results) in explicit data-boundary tags (`<untrusted_data source="...">...</untrusted_data>`).
   - Scan external payloads with a deterministic heuristic/pattern filter for high-confidence injection signatures (e.g., role-override directives, hidden system prompt exfiltration attempts, encoded shell payloads) and flag/quarantine before tool execution.
3. **Encrypted Secret Vault**:
   - Protect stored API keys and OAuth tokens using authenticated encryption (`ChaCha20-Poly1305` or `AES-256-GCM`) with key derivation (`Argon2id` / `scrypt`) rather than plaintext JSON.

### Pillar B: Smart Multi-Model Cost & Latency Router
In 2026, running every subtask on a frontier model wastes 80%+ of API budget. Implement a deterministic **Complexity-Aware Router**:
- **Tier 1 — Fast / Local (`fast`)**: Simple greetings, classification, summarization, reminders, status checks → route to local Ollama / Gemini Flash / Haiku / mini models.
- **Tier 2 — Standard (`balanced`)**: Multi-tool everyday tasks, drafting, web research, code edits → route to mid-tier models.
- **Tier 3 — Deep Reasoning (`reasoning`)**: Architecture planning, complex debugging, multi-step DAG decomposition, security audits → route to frontier reasoning models.
- **Automatic Fallback**: On HTTP 429 / 5xx / timeout, seamlessly fall back to the next configured provider without dropping the user's conversation state.

### Pillar C: Protocol-First Interoperability (MCP + A2A)
- **MCP (Model Context Protocol)**: Support both `stdio` and `Streamable HTTP` transports, dynamic tool discovery, and per-server timeout/circuit-breaker isolation.
- **A2A (Agent-to-Agent) Readiness**: Expose a lightweight Agent Card (`/.well-known/agent.json` or structured JSON manifest) declaring agent name, version, capabilities, supported skills, and auth requirements so other agents can discover and delegate tasks cleanly.

### Pillar D: Universal `SKILL.md` Ecosystem
Adopt the open `SKILL.md` progressive-disclosure standard (`~/.agents/skills/<name>/SKILL.md` and `<workspace>/.agents/skills/<name>/SKILL.md`):
- Parse YAML frontmatter (`name`, `description`) at startup (~50 tokens/skill) without loading full markdown bodies into context.
- Load full `SKILL.md` instructions on demand when user intent matches.
- Provide a 1-command installer (`<cli> skills install <github-repo-or-skill>` / `<cli> skills list`) compatible with `outstanding-skills` and community skill repos.

### Pillar E: Everyday-User "Make Life Easy" Experience
A truly great 2026 personal agent isn't just for DevOps engineers — any non-technical user should feel superpowers in 60 seconds:
- **Zero-Friction Onboarding**: Interactive setup wizard with sensible defaults, free-tier/local model detection, and bilingual/RTL support.
- **Ready-to-Use Life Workflows**: Morning briefings, WhatsApp/Telegram quick assistant, Android ADB phone automation, expense/note capture, web research summaries, scheduled reminders.

---

## 2. Implementation Workflow

1. **Inspect Existing Packages First**: Map existing `agent/`, `providers/`, `tools/`, `skills/`, `mcp/`, `security/` packages before writing new code — extend existing interfaces rather than duplicating them.
2. **Keep Binary Footprint Ultra-Light**: Prefer Go standard library (`net/netip`, `crypto/cipher`, `regexp`, `encoding/json`) over heavy third-party dependencies.
3. **Write Focused Unit Tests**: Every new security guard, router rule, and skill parser MUST ship with table-driven unit tests covering both benign and adversarial inputs.

---

## 3. Anti-Slop Guardrails

- ❌ **Never bolt on heavy external dependencies** that bloat memory or binary size on edge/Termux devices. ✅ Use Go stdlib (`net/netip`, `golang.org/x/crypto`) whenever possible.
- ❌ **Never break existing CLI flags or config schemas** without backward-compatible defaults. ✅ Make new 2026 features opt-in or safely defaulted.
- ❌ **Never write "security theater" stubs** (empty functions or TODOs). ✅ Implement real, tested CIDR checks, pattern detectors, and routing logic.

---

## 4. Mandatory Pre-Delivery Verification Gate

- [ ] Every new module compiles cleanly (`go build ./...`) and passes `go vet ./...`.
- [ ] Unit tests exist and pass (`go test ./...`) for every added security guard, router tier, and skill loader.
- [ ] Memory/dependency footprint remains minimal (no unnecessary heavy deps added to `go.mod`).
- [ ] Documentation (`README.md`, `ROADMAP.md`, `CHANGELOG.md`) accurately reflects only what is actually implemented and tested.
