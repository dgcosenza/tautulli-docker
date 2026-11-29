#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -gt 0 ]; then
  exec "$@"
fi

DATA_DIR="/config"
if [ ! -w "${DATA_DIR}" ]; then
  if awk -v d="${DATA_DIR}" '$2 == d {f=1} END {exit !f}' /proc/mounts 2>/dev/null && [ "${ALLOW_EPHEMERAL_FALLBACK:-false}" != "true" ]; then
    echo "ERROR: Mounted volume ${DATA_DIR} is not writable by UID $(id -u):GID $(id -g)." >&2
    echo "Fix: run 'chown -R $(id -u):$(id -g) <host_config_dir>' or use a Docker named volume (or set ALLOW_EPHEMERAL_FALLBACK=true)." >&2
    exit 1
  fi
  echo "WARN: ${DATA_DIR} is not writable by uid $(id -u):$(id -g); using ephemeral /tmp/tautulli-config." >&2
  DATA_DIR="/tmp/tautulli-config"
  mkdir -p "${DATA_DIR}"
fi

exec /usr/bin/python3 /opt/tautulli/Tautulli.py \
  --datadir "${DATA_DIR}" \
  --config "${DATA_DIR}/config.ini" \
  --port "${TAUTULLI_PORT:-8181}" \
  --nolaunch
