---
name: go-ci-release
description: >-
  Fix Go CI/CD pipelines, migrate golangci-lint v1 configs to v2, resolve Go lint/vet/test
  and govulncheck errors, and ship clean Semantic Versioning releases with GoReleaser v2,
  GitHub Actions, and GHCR Docker images. Use when pr.yml or golangci-lint fails, or when
  preparing a Go project release.
---

# Go CI, `golangci-lint` v2 & Release Engineering (`go-ci-release`)

Deterministic playbook for diagnosing and fixing Go CI pipelines, migrating `.golangci.yaml` from v1 to v2, eliminating Go compiler/lint/race/vulnerability errors, and shipping production releases with GoReleaser v2.

---

## 1. `golangci-lint` v2 Migration & Error Resolution

When GitHub Actions (`golangci/golangci-lint-action@v9` or `version: latest`) fails with:
`Error: can't load config: unsupported version of the configuration: ""`

That means the runner installed **`golangci-lint` v2.x**, while `.golangci.yaml` is still using **v1 schema**.

### Required v1 → v2 Schema Transformations

| v1 Config (Broken in v2) | v2 Config (Required) |
| :--- | :--- |
| *(no version field)* | `version: "2"` at top of `.golangci.yaml` |
| `linters-settings:` (top-level) | `linters:` → `settings:` |
| `linters.disable` with `default` omitted | Set `linters.default: standard` (or `all` / `none`) explicitly |
| `gci`, `gofmt`, `gofumpt`, `goimports` under `linters` | Move to top-level `formatters:` (`enable:` + `settings:`) |
| `issues.exclude-rules:` | Move to `linters.exclusions.rules:` |
| `linters.disable` containing removed v1 linters (`tenv`, `exportloopref`, `execinquery`, `gomnd`, `wsl` v1) | Remove deprecated/renamed v1 linters (e.g., `gomnd` → `mnd`, `tenv` → `usetesting`) |
| `govet.enable-all: true` with `disable: [fieldalignment]` | Keep under `linters.settings.govet` |
| `revive.enable-all-rules: true` | Keep under `linters.settings.revive` |
| `gci.custom-order: true` | Removed in v2 (order of `sections` is always respected under `formatters.settings.gci`) |

### Minimal Valid `.golangci.yaml` v2 Skeleton

```yaml
version: "2"

linters:
  default: standard
  disable:
    - errcheck
  settings:
    govet:
      enable-all: true
      disable:
        - fieldalignment
    misspell:
      locale: US
  exclusions:
    generated: lax
    rules:
      - path: _test\.go$
        linters:
          - funlen
          - gocognit
          - gocyclo

formatters:
  enable:
    - gci
  settings:
    gci:
      sections:
        - standard
        - default
        - localmodule

issues:
  max-issues-per-linter: 0
  max-same-issues: 0
```

### CI Workflow (`pr.yml`) Best Practices

1. **Pin `golangci-lint` major/minor version** (e.g. `version: v2.15` or `version: v2`) instead of unpinned `latest` to prevent sudden breaking upgrades, OR keep `version: v2` with `version: "2"` in `.golangci.yaml`.
2. **Enable `verify: false`** only if `golangci-lint` config validation is run separately; prefer `verify: true` once `.golangci.yaml` is migrated to v2 so schema errors are caught immediately.
3. **Run steps in fail-fast order**:
   1. `go generate ./...`
   2. `go vet ./...`
   3. `golangci-lint` (`--timeout=5m`)
   4. `govulncheck ./...`
   5. `go test -race ./...`

---

## 2. Local Go Verification Loop

Run from the repository root (PowerShell / Bash):

```powershell
# 1. Verify module graph & compilation
go mod tidy -diff
go build ./...

# 2. Run static analysis
go vet ./...

# 3. Run unit tests (add -race on Linux/macOS or when CGO_ENABLED=1)
go test ./...

# 4. Run golangci-lint if installed locally
golangci-lint config verify
golangci-lint run --timeout=5m
```

If `golangci-lint` is not installed locally, verify `.golangci.yaml` strictly against the v2 schema table above and run `go vet ./...` + `go test ./...`.

---

## 3. Production Release Workflow (GoReleaser v2 + SemVer)

1. **Version Sync**: Update version constants (`pkg/constants` or `Makefile` / `website/package.json` / `README.md`) to match the target SemVer tag (e.g., `v2.0.0`).
2. **Keep a Changelog (`CHANGELOG.md`)**: Add a dated `## [X.Y.Z] - YYYY-MM-DD` section with `Added`, `Changed`, `Fixed`, and `Security` subsections.
3. **Pre-Release Dry Run** (never push/tag until user approves):
   - Verify `.goreleaser.yaml` has `version: 2`.
   - Verify `go build ./...` and `go test ./...` pass with zero failures.
   - Verify `CHANGELOG.md` and `ROADMAP.md` reflect all shipped work.
4. **Release Execution Commands** (provide to user for final approval):
   ```powershell
   git tag -a vX.Y.Z -m "Release vX.Y.Z"
   git push origin main --tags
   # Or trigger GitHub Actions release workflow:
   gh workflow run release.yml -f tag=vX.Y.Z
   ```

---

## 4. Anti-Slop Guardrails

- ❌ **Never downgrade `golangci-lint-action` to v1** just to silence a v2 schema error. ✅ **Always migrate `.golangci.yaml` to `version: "2"`** so the repo stays compatible with modern Go 1.25+/1.26+ toolchains.
- ❌ **Never add `//nolint` everywhere** to hide real bugs. ✅ Fix actual `govet`, `ineffassign`, `staticcheck`, and `errcheck` issues in code.
- ❌ **Never push tags or trigger live releases** without explicit user confirmation and green local tests.

---

## 5. Mandatory Pre-Delivery Verification Gate

Before finishing any Go CI or release task, confirm:
- [ ] `.golangci.yaml` starts with `version: "2"` and contains zero v1-only top-level keys (`linters-settings`, `issues.exclude-rules`, `gci.custom-order`).
- [ ] `go build ./...` succeeds cleanly with exit code 0.
- [ ] `go vet ./...` reports zero errors.
- [ ] `go test ./...` passes all packages (or any pre-existing environmental skips are documented).
- [ ] `CHANGELOG.md` and release commands are accurate and ready.
