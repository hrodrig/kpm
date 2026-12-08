# Roadmap — kpm

<a id="top"></a>

Product path from scaffold through **v1.3.0** (shipped) and remaining audit.
Behavior contract: [SPECIFICATIONS.md](../SPECIFICATIONS.md). Shipped history:
[CHANGELOG.md](../CHANGELOG.md). Band plans (when needed): `docs/plan-X.Y.Z.md`.

**v1.0 cut (decided):** tag `v1.0.0` only when CORE + adjacent
(`recommend`, `capacity`, `tui`) + optional facades (notifications
multi-sink, MCP stdio+HTTP, server embedded charts) are **stable and
normative**. `kpm-selfhosted` (cron/Helm) is out of band — does not block 1.0.

**Last reviewed:** 2026-12-08

---

## Current focus

| Band | Focus | Plan |
|------|-------|------|
| **0.2.x–0.9.x** | Core → Insights → Notify → MCP → Server → Scale → Honesty → Capacity truth + restore | shipped `v0.2.0`–`v0.9.0` |
| **1.0.0** | Harden and tag; no new surface | shipped `v1.0.0` — [plan-1.0.0.md](./plan-1.0.0.md) |
| **1.2.0** | Go 1.27.4 / MPTCP; store-backed members; per-container cards; take-home docs | shipped `v1.2.0` |
| **1.3.0** | Security/store/recommend harden `#171`–`#173` + serve UI `#168`/`#169` + supply-chain | shipped `v1.3.0` — [plan-1.3.0.md](./plan-1.3.0.md) |
| **Current** | Remaining post-1.2 audit `#174`–`#178` | [plan-1.3.0.md](./plan-1.3.0.md) (open units) |

Scale band detail: [plan-0.7.0.md](./plan-0.7.0.md) (`v0.7.0`).

---

## Semver bands

```mermaid
flowchart LR
  scaffold["0.1.0 scaffold"] --> core["0.2.x Core"]
  core --> insights["0.3.x Insights"]
  insights --> notify["0.4.x Notify"]
  notify --> mcp["0.5.x MCP"]
  mcp --> server["0.6.x Server"]
  server --> scale["0.7.x Scale"]
  scale --> honesty["0.8.x Honesty"]
  honesty --> freeze["0.9.x truth+restore"]
  freeze --> v1["1.0.0 Stable"]
```

| Band | SPEC | Status |
|------|------|--------|
| **0.1.x** Scaffold | mold + CLI version/sample-config | **Shipped** `v0.1.0` |
| **0.2.x** Core (P1) | §2 sample, store, daemon sample-only, backup, export | **In tree** (SPEC draft v0.4 normative Core) |
| **0.3.x** Insights (P2) | §3–5 recommend, capacity, tui | **Shipped** `v0.3.0` |
| **0.4.x** Notify (P3) | §6 thresholds + multi-sink (slack/webhook/smtp) | **Shipped** `v0.4.0` |
| **0.5.x** MCP (P4) | §7 stdio + HTTP/SSE + ops mux | **Shipped** `v0.5.0` |
| **0.6.x** Server (P5) | §8 analyze-local + charts + JSON API (no SPA) | **Shipped** `v0.6.0` |
| **0.7.x** Scale | nodes snap `#20b` + UI search `#20c` + store caps + serve harden | **Shipped** `v0.7.0` |
| **0.8.x** Honesty | retention/coverage/target/doctor (`#24`–`#28`) + pulled-forward `#30`–`#32` | **Shipped** `v0.8.0` |
| **0.9.x** Truth + restore | Aggregation, `restore`, `capacity fit` (`#110`/`#111`), then E2E/docs/security/packaging (`#20`–`#23`, `#29`) | **Shipped** `v0.9.0` |
| **1.0.0** Stable | Full SPEC surface normative; harden tail, no new surface | **Shipped** `v1.0.0` — [plan-1.0.0.md](./plan-1.0.0.md) |
| **1.1.0** | Liveness `GET /livez` (`/healthz` alias); Go 1.27.3 (`GO-2026-6809`) | **Shipped** `v1.1.0` |
| **1.1.1** | MCP tool annotations; `golang.org/x/net` v0.62.0 (`GO-2026-6866` / `GO-2026-6860`) | **Shipped** `v1.1.1` |
| **1.2.0** | Go 1.27.4 / MPTCP; store-backed members `#156`; per-container cards `#159`; take-home store docs | **Shipped** `v1.2.0` |
| **1.3.0** | Security/store/recommend `#171`–`#173` + serve UI `#168`/`#169` + supply-chain; `#174`–`#178` deferred | **Shipped** `v1.3.0` — [plan-1.3.0.md](./plan-1.3.0.md) |

[↑ Back to top](#top)

---

## Global work items

IDs are **stable across bands**. Cite in CHANGELOG as `(0.X.x #N)`.

> **Number reuse (known, deliberate):** `#24`, `#25` and `#26` were used by the
> shipped 0.2.x band and were re-used by the 0.8.x band when it was drafted. Both
> meanings are live: `CHANGELOG.md` and [plan-0.2.0.md](./plan-0.2.0.md) cite the
> 0.2.x items, while [plan-0.7.0.md](./plan-0.7.0.md) and this file cite the 0.8.x
> items. The 0.2.x numbers are **retired** — they stay in the historical record and
> must not be reassigned, but no new item uses them. From 0.8.x onward every new
> item takes the next number **past the current maximum (`#29`)**: `#30`, `#31`, …

### Shipped — 0.1.x

| ID | Item | Status |
|----|------|--------|
| — | Repo mold, `kpm version`, `--print-sample-config`, SPEC draft v0.3 | Done (`v0.1.0`) |

### 0.2.x — Core (P1)

| ID | Item | Status |
|----|------|--------|
| `#1` | Config load (`kpm.yaml`, Viper) + validation for `cluster` / `kube` / `client` / `store` / `sample` / `scope`; `client.id` cascade | **Done** (in tree) |
| `#2` | client-go Metrics + Pods; `kpm sample` one-shot → SQLite | **Done** (one-shot; daemon → `#4`) |
| `#3` | Schema version + retention prune + indexes | **Done** (in tree) |
| `#4` | Daemon loop (`interval_seconds > 0`) sample-only; SIGINT/TERM clean | **Done** (in tree) |
| `#5` | `kpm backup` (SQLite `VACUUM INTO`) | **Done** (in tree) |
| `#6` | `kpm export` csv/tsv + filters | **Done** (in tree) |
| `#7` | Exit codes 0/1/2 for cluster/RBAC fail-closed | **Done** (exit `2` wired) |
| `#24` | FreeBSD + OpenBSD port skeletons + `make port-*-sync` / `dist-*` | **Done** (in tree) — *number retired* |
| `#25` | VHS `docs/demo.tape` + `docs/demo.gif` (offline Core CLI demo) | **Done** (in tree) — *number retired* |
| `#26` | Document `kubectl kpm` plugin (`install-kubectl-plugin`, man, README) | **Done** (in tree) — *number retired* |

**Success:** fixtures or kind+metrics-server path; SPEC §2 normative; cover ≥ 80%.

### 0.3.x — Insights (P2)

| ID | Item | Status |
|----|------|--------|
| `#8` | Shared read model (live snapshot helpers) | **In tree** (`internal/live`) |
| `#9` | `kpm recommend` (dual grain, p/0.70, offline) | **In tree** (`kpm recommend`) |
| `#9b` | Persist recommend + score + **TUI delta feed** (**P2 required**) | **In tree** (`--record` / `--score`) |
| `#10` | `kpm capacity` table | **In tree** (`kpm capacity`) |
| `#11` | `kpm tui` (+ `capacity --tui`): heatmap + delta vs last recommend | **In tree** (`kpm tui`) |
| `#11b` | TUI Enter: owner template (Deploy/STS/DS) vs live Pod resources | **In tree** (Enter detail) |

**Band plan:** [docs/plan-0.3.0.md](./plan-0.3.0.md).

**Success (P2 exit):** `#8`–`#11` **and** `#9b`; SPEC §3–5 normative; VHS if help/UX change.
TUI **must** show deviation vs last recommendation when a `#9b` snapshot exists.

### 0.4.x — Notifications (P3)

Checklist detail: [plan-0.4.0.md](./plan-0.4.0.md) (`[x]`/`[ ]` — keep history).

| ID | Item | Status |
|----|------|--------|
| `#12` | Rule engine (hold / repeat / resolve / dedupe) | **Done** (`v0.4.0`) |
| `#13` | Built-in 80% defaults + startup log when rules empty | **Done** (`v0.4.0`) |
| `#14` | Multi-sink fan-out: `slack`, `webhook` (`generic`/`discord`/`teams`), `smtp`; fail-closed `*_env` | **Done** (`v0.4.0`) |
| `#15` | `kpm notify-test` | **Done** (`v0.4.0`) |

**Success:** SPEC §6 normative; daemon + notify without MCP/server.
**Note:** PagerDuty via generic `webhook` (no native type). Loki deferred.

### 0.5.x — MCP (P4)

Checklist detail: [plan-0.5.0.md](./plan-0.5.0.md) (`[x]`/`[ ]` — keep history).

| ID | Item | Status |
|----|------|--------|
| `#16a` | Shared daemon HTTP mux (`internal/httpserver`): `/healthz`, `/readyz`, process `/metrics`; listen via `mcp.listen` | **Done** (`v0.5.0`) |
| `#16` | `kpm mcp` stdio read-only store tools (`list_samples`, `summarize_window`, `list_recommendations`, `get_status`) | **Done** (`v0.5.0`) |
| `#17` | HTTP/SSE on same mux when `mcp.enabled`; bearer + gghstats-style access control (SPEC §7.2) | **Done** (`v0.5.0`) |

**Success:** SPEC §7 normative; ops probes on MCP listen; core unaware of MCP.
**Non-goal this band:** REST `/api/*` / charts (→ P5); Prometheus re-export of pod metrics; live-cluster MCP tools.

### 0.6.x — Server (P5)

Checklist detail: [plan-0.6.0.md](./plan-0.6.0.md) (`[x]`/`[ ]` — keep history).

| ID | Item | Status |
|----|------|--------|
| `#19a` | Facade listen / `kpm serve` **without** sample loop (analyze-local) | **Done** (PR) |
| `#19` | JSON `/api/v1/*` + bearer; shared read model; optional live | **Done** (PR) |
| `#18` | Embedded charts UI (history + drawers + time windows) on shared mux | **Done** (PR) |
| `#18b` | Recommend UI: **Kustomize patch/diff** copy/download (no cluster apply) | **Done** (PR) |
| `#18c` | Cards + summary: oversized / undersized / ok / no-req from recommend store | **Done** (PR) |

**Success:** SPEC §8 normative (incl. analyze-local + §8.3/§8.4); **no** SPA/npm app.
**Note:** Primary story = copy SQLite to laptop → charts/MCP/HTTP with collection off; kube live is optional enrichment.
**Non-goal:** server/CLI applying CPU/mem patches live (GitOps overwrites) — SPEC §15.9.
Visual guidance for templates: [ai-design-skills](https://github.com/elayadesign/ai-design-skills)
(Part B tokens) + [Hallmark](https://github.com/nutlope/hallmark) (anti-slop audit) —
see [plan-0.6.0 Visual guidance](./plan-0.6.0.md#visual-guidance); no SPA/npm;
no landing funnel. Marketing sites (`kpm-webs`) stay a separate repo.

### 0.7.x — Scale

| ID | Item | Status |
|----|------|--------|
| `#20b` | Node / capacity under-demand SQLite snapshots + analyze-local panel | **Shipped** `v0.7.0` |
| `#20c` | Serve UI **search/filter** (ns / owner / grain / verdict) for large grids | **Shipped** `v0.7.0` |
| — | Store SQL LIMIT / indexes; series batch; rate-limit vs static UI | **Shipped** `v0.7.0` |
| — | Harden leftovers (SMTP deadline, sample retry budget, `allowed_hosts`, WAL modes, CronJob patch, RS→Deploy) | **Shipped** `v0.7.0` |

Plan: [plan-0.7.0.md](./plan-0.7.0.md). **Shipped** `v0.7.0`.

### 0.8.x — Honesty (thin)

Plan: [plan-0.8.0.md](./plan-0.8.0.md). **Shipped** `v0.8.0`.

| ID | Item | Issue | Status |
|----|------|-------|--------|
| `#24` | Warn when `retention_days` < recommend window | [#87](https://github.com/hrodrig/kpm/issues/87) | **Done** |
| `#25` | Separate CPU vs memory `target_utilization` | [#91](https://github.com/hrodrig/kpm/issues/91) | **Done** |
| `#26` | Window coverage by days-with-samples | [#92](https://github.com/hrodrig/kpm/issues/92) | **Done** |
| `#27` | Percentile / `--score` docs first-class | [#93](https://github.com/hrodrig/kpm/issues/93) | **Done** |
| `#28` | `kpm doctor` (metrics-server / store / history) | [#94](https://github.com/hrodrig/kpm/issues/94) | **Done** |
| `#30` | Rate-limit buckets grouped by IPv6 `/64` | [#88](https://github.com/hrodrig/kpm/issues/88) | **Done** |
| `#31` | SMTP `Subject` RFC 2047 + CR/LF rejection + `require_starttls` | [#89](https://github.com/hrodrig/kpm/issues/89) | **Done** |
| `#32` | Release fails unless the tag is on `main`; scope workflow permissions | [#90](https://github.com/hrodrig/kpm/issues/90) | **Done** |

**Why `#30`–`#32` are here:** pulled forward from the 0.9.x Freeze parked list
(Claude 2026-10-14 re-audit). Each is a closed-scope correctness gap with a
one-file centre of gravity; leaving them in Freeze risked shipping `v1.0.0` with
them still open. `#22` keeps the remaining security-pass and RBAC items.

**Success:** every number kpm prints is backed by the configuration it needs — no
retention/window conflict, no rotatable rate limit, no unencoded SMTP header, no
tag that publishes a non-`main` state.

### 0.9.x — Capacity truth + restore, then Freeze toward 1.0

| ID | Item | Status |
|----|------|--------|
| `#110` | `kpm restore` — replace or merge a backup | **In tree** |
| `#111` | `capacity fit`, node pool identity, scheduler-shaped aggregation | **In tree** |
| `#20` | Integration/E2E smoke: `make test-e2e` (binary, no cluster) + `make test-e2e-kind` (kind + metrics-server) | **In tree** |
| `#21` | Docs freeze: SPEC → normative v1.0; man pages; sample config complete | **In tree** |
| `#22` | Security pass. Allowlist fail-closed + RBAC example shipped in `v0.9.0`. Remainder is [plan-1.0.0.md](./plan-1.0.0.md) (`#33`–`#37`) | **Partial** |
| `#23` | Homebrew tap: cask published by GoReleaser to `hrodrig/homebrew-kpm`; needs the `HOMEBREW_TAP_TOKEN` secret | **In tree** |
| `#29` | CLI + SQLite schema freeze notes; 0.x → 1.0 migration notes | **In tree** |

**Moved out of 0.9 → 0.8.x:** the parked re-audit items (IPv6 `/64`, SMTP RFC 2047 /
`require_starttls`, release tag guard) now ship as `#30`–`#32`.

**Success:** no open draft on shipped surface; `make release-check` + Security green.

### 1.0.0 — Stable

Plan: [plan-1.0.0.md](./plan-1.0.0.md). **Cutting.**

- No new commands, flags, or schema. Bearer stays optional on loopback (SPEC §7.2).
- `#33`–`#36` are on `develop`: `trusted_proxies` fail-closed, doctor exit test, sampler vs API reads, CI/release pins. `#37` stays a 1.0.x.
- This commit is the version cut. The annotated tag lands on `main` after `develop` → `main`.
- Semver promise: no breaking CLI/config without a major.
- **1.x after the tag (not blocking):** capacity-table items `#38`–`#44` in [plan-1.0.0.md](./plan-1.0.0.md) (init/sidecar rows, util denominator, node-vs-pod util). json export, mTLS, `kpm-selfhosted`, history-in-TUI stay later.

[↑ Back to top](#top)

---

## Process

1. Work on topic branches from `develop`; PR into `develop`.
2. Large bands get `docs/plan-X.Y.Z.md` (1.0: [plan-1.0.0.md](./plan-1.0.0.md); 1.3: [plan-1.3.0.md](./plan-1.3.0.md)): merge order + success criteria.
3. Promote SPEC sections to **Normative** as each band ships.
4. Never tag `main` / run GoReleaser without explicit operator approval.

[↑ Back to top](#top)
