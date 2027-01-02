# Tautulli - Hardened Debian 13 (trixie-slim) Container Image

[![Daily CI](https://github.com/dgcosenza/tautulli-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/tautulli-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/tautulli-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/tautulli-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/tautulli-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/tautulli-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/tautulli-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/tautulli-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/tautulli-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/tautulli-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/tautulli-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/tautulli-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17236/badge)](https://www.bestpractices.dev/projects/17236)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ftautulli%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/tautulli-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ftautulli%2Fsupply-chain.json)](https://github.com/dgcosenza/tautulli-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ftautulli%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/tautulli-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/tautulli-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/tautulli-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/tautulli-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/tautulli-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/tautulli-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/tautulli-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/tautulli-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/tautulli-docker?label=version&logo=github)](https://github.com/dgcosenza/tautulli-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/tautulli-docker?label=released&logo=github)](https://github.com/dgcosenza/tautulli-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/tautulli-docker?logo=github)](https://github.com/dgcosenza/tautulli-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/tautulli?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/tautulli)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/tautulli/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/tautulli)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/tautulli-docker/pkgs/container/tautulli)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/tautulli-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-GPL--3.0--only-green?logo=opensourceinitiative&logoColor=white)](https://github.com/Tautulli/Tautulli/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/tautulli-docker?logo=github)](https://github.com/dgcosenza/tautulli-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Observability & Alerts):** Companion analytics, stream-monitoring, and notification dashboard for Plex Media Server tracking watch history, concurrent streams, bandwidth, and library stats.

A hardened, rootless multi-arch **Tautulli** monitoring, analytics, and notification container for Plex Media Server built from official tagged releases on **Debian 13 (`trixie-slim`) + Python 3.13**. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/tautulli`](https://hub.docker.com/r/dgcosenza/tautulli)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/tautulli`](https://github.com/dgcosenza/tautulli-docker/pkgs/container/tautulli) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/tautulli`](https://gitlab.com/dgcosenza/containers/container_registry/13089919) (identical signed digest)
- **Source Repository:** [`dgcosenza/tautulli-docker`](https://github.com/dgcosenza/tautulli-docker)

## Overview

`dgcosenza/tautulli` is a drop-in, zero-fixable-CVE replacement for `tautulli/tautulli` and `lscr.io/linuxserver/tautulli`. It runs official `Tautulli/Tautulli` source releases on Debian Security-maintained Python 3.13 as non-root **UID/GID `1000:1000`** with `cap_drop: [ALL]` and `no-new-privileges:true`, includes rootless `/config` writability protection, and probes `/status` on port `8181` in its `HEALTHCHECK`.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Tautulli | `2.19.2` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 67.6 MB, arm64: 195.7 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/tautulli@sha256:45bcad6ace0e0c209ba4bd7d00000b91c36aafe17054bdc57071f563a0a42428` |
| GHCR mirror | `ghcr.io/dgcosenza/tautulli@sha256:45bcad6ace0e0c209ba4bd7d00000b91c36aafe17054bdc57071f563a0a42428` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/tautulli@sha256:45bcad6ace0e0c209ba4bd7d00000b91c36aafe17054bdc57071f563a0a42428` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (32 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/tautulli`), **GHCR** (`ghcr.io/dgcosenza/tautulli`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/tautulli`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `2.19.1`) | Moving | Latest verified build for that upstream release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

Pin production deployments by immutable digest: `dgcosenza/tautulli@sha256:<digest>` or `ghcr.io/dgcosenza/tautulli@sha256:<digest>`.

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Native x86_64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Native ARM64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` before `docker compose up -d`.

```bash
docker run -d --name tautulli --restart unless-stopped \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -p 127.0.0.1:8181:8181 \
  -v tautulli_config:/config \
  dgcosenza/tautulli:latest
```

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/tautulli-docker/blob/main/docker-compose.example.yml):

```yaml
services:
  tautulli:
    image: dgcosenza/tautulli:latest
    container_name: tautulli
    restart: unless-stopped
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true
    ports:
      - "127.0.0.1:8181:8181"
    environment:
      TZ: "Etc/UTC"
      TAUTULLI_PORT: "8181"
    volumes:
      - tautulli_config:/config

volumes:
  tautulli_config:
```

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `TAUTULLI_PORT` | `8181` | HTTP listening port for the Tautulli web server. |
| `TZ` | `Etc/UTC` | Container timezone. |

**Ports:** `8181/tcp` (Tautulli WebUI). **Volumes:** `/config` (`config.ini`, `tautulli.db`, logs, backups). **User:** `tautulli` (`UID/GID 1000:1000`). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=25s --retries=3 \
  CMD ["/usr/local/bin/tautulli-healthcheck"]
```

Probes `http://127.0.0.1:${TAUTULLI_PORT}/status` and verifies HTTP `200`.

## Upgrade / Migration from `linuxserver/tautulli` or `tautulli/tautulli`

1. Ensure `/config` is owned by `1000:1000` (`chown -R 1000:1000 ./config`).
2. Replace image with `dgcosenza/tautulli@sha256:<digest>`.

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/tautulli-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/tautulli:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/tautulli:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/tautulli:latest)

gh attestation verify oci://ghcr.io/dgcosenza/tautulli:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated in CI by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Hardened runtime:** Runs under `tini` PID 1 with least-privilege capabilities and `no-new-privileges:true`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/tautulli-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/tautulli:local .
./tests/smoke.sh dgcosenza/tautulli:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/tautulli-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:25 UTC** with `--no-cache`: refreshes the `debian:13.8-slim` digest and OS security patches, runs smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`, publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry, creates a signed GitHub Release, syncs docs & Docker Hub overview, and manages a single `ci-failure` issue.

## Design Decisions

- **Multi-stage build without `git` or `pip` in runtime:** Clones the tagged release in the builder stage and copies only the clean runtime tree to `debian:13.8-slim`.
- **Rootless UID `1000:1000`:** Runs without root or s6-overlay.

## License

Packaging, scripts, workflows, and documentation (`packaging: MIT`, `upstream: GPL-3.0-only`) are licensed under the [MIT License](https://github.com/dgcosenza/tautulli-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**. Third-party upstream notices: [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/tautulli-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream project: [Tautulli/Tautulli](https://github.com/Tautulli/Tautulli).
