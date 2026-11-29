# Changelog

All notable changes to this image are documented in this file.
Maintainer: **Daniel G. Cosenza from FNX Labs**.

<!-- changelog:auto -->

## [2.19.1] — 2026-11-29

### Automated Daily Build
- Verified components: Tautulli `2.19.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (24 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/tautulli@sha256:29cec84173ff524a2a32a4d724469763e8664dcd9d28628f4928d7b097811c20` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [2.19.1] — 2026-11-28

### Automated Daily Build
- Verified components: Tautulli `2.19.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (24 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/tautulli@sha256:4d32cbefec1dc60e47474d6278158e2c05ffaf761bc8844291257a0289582445` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [2.19.1] — 2026-11-28

### Added
- Initial hardened multi-arch (`linux/amd64`, `linux/arm64`) Debian 13 (`trixie-slim`) Tautulli `2.19.1` image with rootless execution, `/status` healthcheck, Cosign OIDC signing, SPDX/CycloneDX SBOMs, and SLSA Build L3 provenance.
