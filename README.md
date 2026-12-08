# kpm — Kubernetes Pods Metrics

<a id="top"></a>

[![Version](https://img.shields.io/badge/version-1.3.0-blue)](https://github.com/hrodrig/kpm/releases)
[![GitHub release](https://img.shields.io/github/v/release/hrodrig/kpm)](https://github.com/hrodrig/kpm/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Go 1.27.4](https://img.shields.io/badge/Go-1.27.4-00ADD8.svg)](https://go.dev/dl/)
[![CI](https://github.com/hrodrig/kpm/actions/workflows/ci.yml/badge.svg)](https://github.com/hrodrig/kpm/actions/workflows/ci.yml)
[![Security](https://github.com/hrodrig/kpm/actions/workflows/security.yml/badge.svg)](https://github.com/hrodrig/kpm/actions/workflows/security.yml)
[![CodeQL](https://github.com/hrodrig/kpm/actions/workflows/codeql.yml/badge.svg)](https://github.com/hrodrig/kpm/actions/workflows/codeql.yml)
[![gghstats clones](https://gghstats.hermesrodriguez.com/api/v1/badge/hrodrig/kpm?metric=clones)](https://gghstats.hermesrodriguez.com/hrodrig/kpm)
[![pkg.go.dev](https://pkg.go.dev/badge/github.com/hrodrig/kpm)](https://pkg.go.dev/github.com/hrodrig/kpm)
[![deps.dev](https://img.shields.io/badge/deps.dev-go%20module-blue)](https://deps.dev/go/github.com%2Fhrodrig%2Fkpm)
[![M8ven Score](https://m8ven.ai/badge/mcp/hrodrig-kpm-13s1g3?v=68d024ec21673c75674e24cbc82c98cb)](https://m8ven.ai/mcp/hrodrig-kpm-13s1g3?s=readme)

**Repo:** [github.com/hrodrig/kpm](https://github.com/hrodrig/kpm) · **Releases:** [GitHub Releases](https://github.com/hrodrig/kpm/releases) · **Spec:** [SPECIFICATIONS.md](SPECIFICATIONS.md) · **Compare:** [docs/compare.md](docs/compare.md) · **Roadmap:** [docs/ROADMAP.md](docs/ROADMAP.md) · **RBAC:** [docs/rbac.md](docs/rbac.md) · **MCP:** [docs/mcp.md](docs/mcp.md) · **Operator:** [kpm-selfhosted](https://github.com/hrodrig/kpm-selfhosted) · **Changelog:** [CHANGELOG.md](CHANGELOG.md) · **Contributing:** [CONTRIBUTING.md](CONTRIBUTING.md)

<a id="early-development-disclaimer"></a>

> **1.0.** [SPECIFICATIONS.md](SPECIFICATIONS.md) is **normative** for this
> release. Recommendations are **advisory** — you own production resource changes.
> **Use at your own risk.** The software is provided under the
> [MIT License](./LICENSE) **“AS IS”**, without warranty of any kind
> (see [LICENSE](./LICENSE)).

**The problem:** Cluster CPU/memory **requests** often dwarf real utilization
(oversizing). Snapshots (`kubectl top`, kube-capacity) lack history. Full
Prometheus + VPA/Goldilocks stacks are heavy for a laptop/bastion workflow.

**How kpm solves it:** a single-binary CLI (**client-go**, no `kubectl`
subprocess) that samples pod CPU/memory into **local SQLite** and surfaces
**rightsizing recommendations** (rules over historical p95 vs requests/limits),
plus capacity/TUI and optional notify/MCP/**server charts** — see the SPEC.
Bastion-first; in-cluster packaging later via
**[kpm-selfhosted](https://github.com/hrodrig/kpm-selfhosted)** (same product vs
operator split as [kwd](https://github.com/hrodrig/kwd) / [kzero](https://github.com/hrodrig/kzero) / [groot](https://github.com/hrodrig/groot)).

### What’s new in 1.3 — Audit harden + serve UI pressure

- **Security harden** — HTTP/MCP/notify access control, timeouts, CSP, secret redaction ([#171](https://github.com/hrodrig/kpm/issues/171)).
- **Store integrity** — merge/restore/WAL/retention/`MaxScanRows` ceilings ([#172](https://github.com/hrodrig/kpm/issues/172)).
- **Recommend fidelity** — namespace-scoped workload grain keys + sampling/scoring fixes ([#173](https://github.com/hrodrig/kpm/issues/173)).
- **Analyze-local UI** — sticky toolbar + CPU|Mem metric control ([#168](https://github.com/hrodrig/kpm/issues/168)); util pressure badges ([#169](https://github.com/hrodrig/kpm/issues/169)).
- **Supply-chain** — sigstore bundle for `checksums.txt`, verified `scripts/install.sh`, scanner/GoReleaser pins.

Contract: **[SPECIFICATIONS.md](SPECIFICATIONS.md)** · band: **[plan-1.3.0](docs/plan-1.3.0.md)** · path: **[ROADMAP](docs/ROADMAP.md)**.

Remaining audit items `#174`–`#178` stay open for a follow-up band.

### What’s new in 1.2 — Toolchain and analyze-local grain

- **Go 1.27.4** — [GO-2026-6859](https://pkg.go.dev/vuln/GO-2026-6859) / CVE-2026-97054 (`net/http` MaxBytesReader header race).
- **MPTCP disabled** on HTTP listeners ([#158](https://github.com/hrodrig/kpm/issues/158) / CVE-2026-98432 exposure path).
- **Store-backed drawer members** — Pods list from SQLite when `/live` is down ([#156](https://github.com/hrodrig/kpm/issues/156)).
- **One chart card per container** — req/lim and badges no longer mix sidecars ([#159](https://github.com/hrodrig/kpm/issues/159)).
- **Thousands separators** in analyze-local sample counts; **`kpm serve`** startup banner with build metadata.
- **[docs/take-home-store.md](docs/take-home-store.md)** — `kpm backup` before laptop analyze; `recommend --record` vs `capacity --record-nodes`.

Contract: **[SPECIFICATIONS.md](SPECIFICATIONS.md)** · path: **[ROADMAP](docs/ROADMAP.md)**.

### What’s new in 1.1 — Liveness

- **`GET /livez`** — liveness. `GET /healthz` is the same handler, so probes that already call `/healthz` keep working.
- **Go 1.27.3** — [GO-2026-6809](https://pkg.go.dev/vuln/GO-2026-6809). `crypto/x509` in 1.27.2 trusted a compromised intermediate.
- **1.1.1** — MCP tools advertise all four annotations; `golang.org/x/net` **v0.62.0** (GO-2026-6866 / GO-2026-6860).

Contract: **[SPEC §7.4](SPECIFICATIONS.md)** · path: **[ROADMAP](docs/ROADMAP.md)**.

### What’s new in 1.0 — Harden

No new commands, flags, or schema. The frozen contract is what ships.

- **`trusted_proxies` fails closed** — an entry that does not parse refuses to start.
- **HTTP reads leave the sampler’s connection free** — a separate SQLite pool, a 15s cap on series and workload queries, batches of 20.
- **Supply chain** — Actions by commit SHA, pinned govulncheck / Grype / GoReleaser, image digests, image SBOM.
- **Where kpm sits** — [docs/compare.md](docs/compare.md).

Contract: **[SPECIFICATIONS.md](SPECIFICATIONS.md)** · band notes: **[plan-1.0.0](docs/plan-1.0.0.md)** ·
path: **[ROADMAP](docs/ROADMAP.md)**.

### What’s new in 0.9 — Capacity truth and restore

- **Numbers that match the scheduler** — `capacity` now counts **init containers**
  (it never did, which under-reported requests and over-reported headroom) and ignores
  **`Succeeded`/`Failed` pods** (it counted them, which over-reported demand).
- **`kpm capacity fit`** — answers *does this workload land here*, not *how much is
  free*: cordon, taints/tolerations, `nodeSelector`, required affinity, requests. It also
  prints what it does **not** model — affinity spread, topology constraints, volume zone
  binding, fragmentation — because a number without that caveat reads as authoritative.
- **Node pool identity** — persisted (schema v7). A taint partitions *who may use* a node,
  not whether the node exists, so a dedicated tainted pool keeps contributing capacity
  instead of vanishing from the report.
- **`kpm restore`** — replace or `--merge`. Merging dedupes on natural keys, so running it
  twice adds nothing; an older backup is accepted, a newer schema is refused.
- **Exit code `4`** — "the question was answered and the answer is no", distinct from `2`
  (cluster) and `3` (store), so a script can tell *does not fit* from *the query failed*.
- **Frozen contract** — a store written by a newer build is refused **before any DDL
  runs**, so an old binary cannot half-migrate a schema it cannot read. SPEC §2.5/§2.6
  record the schema history and freeze the CLI surface for `1.0.0`.
- **Docs and packaging** — **[docs/rbac.md](docs/rbac.md)** (the minimal ClusterRole,
  derived from the calls in the tree), **[docs/mcp.md](docs/mcp.md)**, a Homebrew cask
  published by GoReleaser, and end-to-end tests that run offline in CI plus
  `make test-e2e-kind` against a real cluster.

Contract: **[SPEC §4](SPECIFICATIONS.md)** · band notes: **[plan-0.9.0](docs/plan-0.9.0.md)** ·
path: **[ROADMAP](docs/ROADMAP.md)**.

### What’s new in 0.8 — Honesty

- **`kpm doctor`** — read-only diagnosis of config, store, history coverage and,
  with `--live`, the cluster Metrics API.
- **Window coverage** — `kpm recommend` reports `days_with_samples`, so a p95
  resting on a fraction of the window is visible instead of implied.
- **Per-resource targets** — `cpu_target_utilization` /
  `memory_target_utilization` override the shared value: CPU throttles, memory
  gets OOMKilled.
- **Honest guards** — warns when `retention_days` < `window_days`, rejects CR/LF
  in SMTP headers, groups rate-limit buckets by IPv6 `/64`, and fails a release
  whose tag is not on `main`.
- **TUI** — the cursor row is highlighted across its full width.
- **Packaging** — the `.deb`/`.rpm` install a `kpm-sample.service` systemd unit,
  never enabled automatically.

Contract: **[SPEC §3](SPECIFICATIONS.md)** · band notes: **[plan-0.8.0](docs/plan-0.8.0.md)** ·
path: **[ROADMAP](docs/ROADMAP.md)**.

### What’s new in 0.7 — Scale

- Analyze-local **search/filter** (namespace, owner, grain, CPU/Mem verdict).
- Offline **node capacity** panel (`kpm capacity --record-nodes` → store).
- Store indexes + SQL caps; series/batch; serve harden leftovers.

Contract: **[SPEC §8](SPECIFICATIONS.md)** · band notes: **[plan-0.7.0](docs/plan-0.7.0.md)** ·
path: **[ROADMAP](docs/ROADMAP.md)**.

### What’s new in 0.6 — analyze-local charts

Take a **consistent** store home with **`kpm backup`**, run **`kpm serve`**, open
charts — **no sample loop required**. Do **not** `cp`/`scp` the live `.db` while
the sampler writes (WAL hot copies often look “malformed”). Guide:
**[docs/take-home-store.md](docs/take-home-store.md)**. Optional live Metrics when
kubeconfig works.

- Workload cards + time windows; oversized / undersized badges from stored recommend
- JSON `GET /api/v1/*` · GitOps patch copy/download (**never** applied)
- Mode chip `live` / `analyze-local` · advisory footer (you own production changes)

Contract: **[SPEC §8](SPECIFICATIONS.md)** · band notes: **[plan-0.6.0](docs/plan-0.6.0.md)** ·
shipped list: **[CHANGELOG](CHANGELOG.md)**

**Walkthrough (DEV.to):** [kpm — Kubernetes rightsizing without Prometheus, history on your laptop](https://dev.to/hrodrig/kpm-kubernetes-rightsizing-without-prometheus-history-on-your-laptop-4272)

![kpm — Kubernetes Pods Metrics](docs/kpm-hero-oss.jpg)

![kpm serve — analyze-local charts with oversized / undersized badges](docs/kpm-serve-analyze-local-dark.png)

*`kpm serve` (dark): summary strip and per-workload CPU/Mem verdicts. Advisory only — never applied to the cluster.*

![kpm tui — CPU vs request spectrum across pods](docs/kpm-tui-cpu-request-13pods.gif)

*Live TUI (`kpm tui`): graded util vs request with Δ vs last recommend when recorded. Still image:
[screenshot](docs/kpm-tui-cpu-request-13pods.png).*

![kpm flow — sample to SQLite to recommend, serve, MCP](docs/kpm-flow-diagram.png)

*History first: `kpm sample` → local SQLite; recommend / serve / MCP read the store; `capacity` / `tui` stay live one-shots.*

**Related tools (same maintainer):**
- **[kpm](https://github.com/hrodrig/kpm)** — Kubernetes Pods Metrics (this repo; deploy: [kpm-selfhosted](https://github.com/hrodrig/kpm-selfhosted))
- **[kwd](https://github.com/hrodrig/kwd)** — Kubernetes workload readiness watchdog ([live traffic](https://gghstats.hermesrodriguez.com/hrodrig/kwd); deploy: [kwd-selfhosted](https://github.com/hrodrig/kwd-selfhosted))
- **[kzero](https://github.com/hrodrig/kzero)** — bastion-first declarative workload reset ([live traffic](https://gghstats.hermesrodriguez.com/hrodrig/kzero); deploy: [kzero-selfhosted](https://github.com/hrodrig/kzero-selfhosted))
- **[groot](https://github.com/hrodrig/groot)** — Kubernetes diagnostics archive ([live traffic](https://gghstats.hermesrodriguez.com/hrodrig/groot); deploy: [groot-selfhosted](https://github.com/hrodrig/groot-selfhosted))
- **[pgwd](https://github.com/hrodrig/pgwd)** — PostgreSQL connection watchdog ([live traffic](https://gghstats.hermesrodriguez.com/hrodrig/pgwd); deploy: [pgwd-selfhosted](https://github.com/hrodrig/pgwd-selfhosted))
- **[gghstats](https://github.com/hrodrig/gghstats)** — GitHub repo traffic beyond 14 days ([live demo](https://gghstats.hermesrodriguez.com); deploy: [gghstats-selfhosted](https://github.com/hrodrig/gghstats-selfhosted))

**Releases** publish **binaries**, **`.deb`** / **`.rpm`**, and
**`ghcr.io/hrodrig/kpm`** (Cosign + SBOM via GoReleaser) from annotated tags on
`main`. Behavior contract: **[SPECIFICATIONS.md](SPECIFICATIONS.md)**.

## Table of contents

- [Early development disclaimer](#early-development-disclaimer)
- [What’s new in 1.3](#whats-new-in-13--audit-harden--serve-ui-pressure)
- [What’s new in 1.2](#whats-new-in-12--toolchain-and-analyze-local-grain)
- [What’s new in 1.1](#whats-new-in-11--liveness)
- [What’s new in 1.0](#whats-new-in-10--harden)
- [What’s new in 0.9](#whats-new-in-09--capacity-truth-and-restore)
- [What’s new in 0.8](#whats-new-in-08--honesty)
- [What’s new in 0.7](#whats-new-in-07--scale)
- [What’s new in 0.6](#whats-new-in-06--analyze-local-charts)
- [How it works](#how-it-works)
- [Compared to similar tools](#compared-to-similar-tools)
- [Status](#status)
- [Roadmap](#roadmap)
- [Install](#install)
- [Quick start](#quick-start)
- [TCP listeners and MPTCP](#tcp-listeners-and-mptcp)
- [Development](#development)
- [License](#license)

---

## How it works

kpm is **history-first**: sample control-plane metrics into **local SQLite**,
then recommend rightsizing offline (no auto-apply). Daemon ticks **always**
persist metrics; notifications / MCP / HTTP charts are optional facades.

```mermaid
flowchart LR
  K8s["Kubernetes API\n+ Metrics API"] --> Sample["kpm sample"]
  Sample --> DB[(SQLite)]
  DB --> Rec["recommend"]
  K8s --> Live["capacity / tui"]
  Sample -.->|"daemon optional"| Opt["notify · MCP · server"]
```

Details (bands, defaults, more diagrams):  
**[docs/measurement-and-rightsizing.md](docs/measurement-and-rightsizing.md)** ·  
**[SPECIFICATIONS.md](SPECIFICATIONS.md)** ·  
**[docs/ROADMAP.md](docs/ROADMAP.md)**

[↑ Back to top](#top)

---

## Compared to similar tools

kpm keeps **metrics-server samples in a local SQLite file** and recommends from that file. It does not read Prometheus, and it does not change the cluster.

| You need | Start here |
|----------|------------|
| Usage right now | `kubectl top` |
| Requests, limits, and util, live, nothing to store | [kube-capacity](https://github.com/robscott/kube-capacity) |
| A recommendation from Prometheus you already run | [KRR](https://github.com/robusta-dev/krr) or [VPA](https://github.com/kubernetes/autoscaler/tree/master/vertical-pod-autoscaler) |
| That recommendation as a page inside the cluster | [Goldilocks](https://github.com/FairwindsOps/goldilocks) |
| Weeks of samples on a laptop, advice you paste into Git | **kpm** |

The matrix, what kpm is not, and when to leave it are in **[docs/compare.md](docs/compare.md)**.

[↑ Back to top](#top)

---

## Status

| Area | State |
|------|--------|
| Repo mold (Make, CI, GoReleaser, man, whitelist `.gitignore`) | **Done** (`v0.1.0`) |
| `kpm version` / `--print-sample-config` | **Done** |
| Core: sample → SQLite, backup / restore, export | **In tree** — band `0.2.x` (`sample` / `backup` / `export`; [ROADMAP](docs/ROADMAP.md)) |
| `kubectl kpm` plugin shim | **Done** (`make install-kubectl-plugin` / release binary) |
| FreeBSD / OpenBSD port skeletons | **In tree** (`contrib/freebsd/`, `contrib/openbsd/`) |
| VHS `docs/demo.gif` | **In tree** (re-record on VERSION bump) |
| `kpm capacity` (live table) | **In tree** (`0.3.x #8`/`#10`) |
| `kpm tui` / `capacity --tui` | **In tree** (`0.3.x #11`; Δ vs recommend — SPEC §5.3.1) |
| `kpm recommend` (offline) | **In tree** (`0.3.x #9` / `#9b`) |
| `kpm doctor` (read-only diagnosis) | **In tree** (`0.8.x #28`; SPEC §1.1) |
| Notifications (multi-sink) | **In tree** (`0.4.x #12`–`#15`; `notify-test`) |
| MCP (`kpm mcp` + daemon HTTP/SSE) | **In tree** (`0.5.x #16a`/`#16`/`#17`) |
| Server charts / JSON API (`kpm serve`) | **In tree** (`v0.6.0` — [plan-0.6.0](docs/plan-0.6.0.md); SPEC §8) |
| Honesty (window coverage, per-resource targets, `kpm doctor`, systemd unit) | **In tree** (`v0.8.0` — [plan-0.8.0](docs/plan-0.8.0.md)) |
| Capacity aggregation + `kpm restore` (terminal pods, init containers, replace/merge) | **In tree** (`0.9.x` — SPEC §2.4 and §4) |
| `kpm capacity fit` (workload-aware placement check) | **In tree** (`0.9.x` — SPEC §4) |
| Scale (search/filter, node snapshots, store caps) | **In tree** (`v0.7.0` — [plan-0.7.0](docs/plan-0.7.0.md)) |
| Homebrew cask | **Published** (`brew install --cask hrodrig/kpm/kpm` → [hrodrig/homebrew-kpm](https://github.com/hrodrig/homebrew-kpm); the release writes the cask) |
| Krew | Deferred |
| [`kpm-selfhosted`](https://github.com/hrodrig/kpm-selfhosted) | Separate operator repo |

[↑ Back to top](#top)

---

## Roadmap

Path to **v1.0.0** (full SPEC stack): **[docs/ROADMAP.md](docs/ROADMAP.md)**.  
Core band plan: **[docs/plan-0.2.0.md](docs/plan-0.2.0.md)**.

[↑ Back to top](#top)

---

## Install

**Verified install script** (checksums fail-closed; cosign verifies `checksums.txt.sigstore.json` when available — requires a release that publishes the sigstore bundle):

```bash
curl -fsSL https://raw.githubusercontent.com/hrodrig/kpm/main/scripts/install.sh | sh
# pin: VERSION=v1.3.0 sh install.sh
# custom bin dir: BINDIR=~/bin sh scripts/install.sh
```

Requires `curl` or `wget`, plus `sha256sum`/`shasum`. Cosign is optional but recommended for authenticity.

**Homebrew:** `brew install --cask hrodrig/kpm/kpm` ([homebrew-kpm](https://github.com/hrodrig/homebrew-kpm)).

**From source:**

```bash
go install github.com/hrodrig/kpm/cmd/kpm@latest
```

[↑ Back to top](#top)

---

## Quick start

```bash
make build
./bin/kpm version
./bin/kpm --print-sample-config > kpm.yml
./bin/kpm --help
# After samples: safe snapshot for a laptop (not a hot cp of store.path)
# ./bin/kpm backup --config ./kpm.yml -o ./metrics-home.db
# Analyze-local charts / MCP — see docs/take-home-store.md and SPEC §8
# ./bin/kpm serve --config ./kpm.yml
```

### kubectl plugin

Same binary under the `kubectl-` prefix → `kubectl kpm …`:

```bash
make install-kubectl-plugin   # installs kubectl-kpm to $(BINDIR), default /usr/local/bin
kubectl kpm version
kubectl kpm sample --config ./kpm.yml
```

GoReleaser ships both `kpm` and `kubectl-kpm`. Krew index deferred.

[↑ Back to top](#top)

---

## TCP listeners and MPTCP

Go 1.24+ enables Multipath TCP by default on Linux listen sockets. MPTCP
listeners are the exposure path for **CVE-2026-98432**, a use-after-free in the
kernel's IPv4 TCP stack reachable before the connection is accepted. kpm opts
out at two levels (same approach as [gghstats](https://github.com/hrodrig/gghstats)):

- `godebug multipathtcp=0` in `go.mod`, so every socket the binary opens
  defaults to plain TCP;
- `net.ListenConfig.SetMultipathTCP(false)` on the shared HTTP listener
  (`kpm serve` and the sample daemon when MCP/server listen), which a
  `GODEBUG` change in the environment cannot re-enable.

This hardens the process; it does **not** fix the kernel. Patch the host
kernel (see your distribution's advisory). Default bind is still
`127.0.0.1:9740` — keep it that way behind a reverse proxy when your scraper
allows it, but note a loopback bind alone does **not** disable MPTCP.

Until you upgrade past this change, older Linux binaries can set
`GODEBUG=multipathtcp=0` in the process environment (fragile; still not a
kernel fix). To confirm the build default:

```bash
go list -f '{{.DefaultGODEBUG}}' ./cmd/kpm
```

The output must include `multipathtcp=0`.

[↑ Back to top](#top)

---

## Development

```bash
make lint
make test
make cover-check
```

BSD port skeletons: `contrib/freebsd/`, `contrib/openbsd/` — sync with
`make port-freebsd-sync` / `make port-openbsd-sync`.  
Terminal demo: `docs/demo.tape` → `docs/demo.gif` (re-record with VHS on VERSION bump).

Before a release tag: **`make release-check`**.

[↑ Back to top](#top)

---

## License

[MIT](./LICENSE)

[↑ Back to top](#top)
