# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG TAUTULLI_VERSION=2.19.1

FROM ${DEBIAN_BASE} AS builder

ARG TAUTULLI_VERSION
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates git \
    && rm -rf /var/lib/apt/lists/* \
    && git clone --depth 1 --branch "v${TAUTULLI_VERSION}" https://github.com/Tautulli/Tautulli.git /opt/tautulli \
    && printf 'v%s\n' "${TAUTULLI_VERSION}" > /opt/tautulli/version.txt \
    && rm -rf /opt/tautulli/.git /opt/tautulli/.github

FROM ${DEBIAN_BASE} AS runtime-root

ARG TAUTULLI_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/tautulli-docker"
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get -y upgrade \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        python3 \
        tini \
        tzdata \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid 1000 tautulli \
    && useradd --uid 1000 --gid 1000 --home-dir /config --shell /usr/sbin/nologin --create-home tautulli \
    && mkdir -p /config /opt/tautulli \
    && chown -R 1000:1000 /config /opt/tautulli

COPY --from=builder --chown=1000:1000 /opt/tautulli /opt/tautulli
COPY --chmod=0755 scripts/entrypoint.sh /usr/local/bin/tautulli-entrypoint
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/tautulli-healthcheck

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG TAUTULLI_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/tautulli-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

ENV TZ=Etc/UTC \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    TAUTULLI_DOCKER=True \
    TAUTULLI_PORT=8181

WORKDIR /opt/tautulli
VOLUME ["/config"]
EXPOSE 8181/tcp

USER 1000:1000

HEALTHCHECK --interval=30s --timeout=5s --start-period=25s --retries=3 \
    CMD ["/usr/local/bin/tautulli-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/tautulli-entrypoint"]

LABEL org.opencontainers.image.title="Tautulli Plex Analytics (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Tautulli monitoring and analytics server for Plex Media Server on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/tautulli" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${TAUTULLI_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="GPL-3.0-only AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.tautulli.upstream_version="${TAUTULLI_VERSION}"
