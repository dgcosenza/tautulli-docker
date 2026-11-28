#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -gt 0 ]; then
  exec "$@"
fi

DATA_DIR="/config"
if [ ! -w "${DATA_DIR}" ]; then
  echo "WARN: ${DATA_DIR} is not writable by uid $(id -u):$(id -g) (host bind-mount likely owned by root; run 'chown -R 1000:1000 ./config' on host). Falling back to /tmp/tautulli-config." >&2
  DATA_DIR="/tmp/tautulli-config"
  mkdir -p "${DATA_DIR}"
fi

exec /usr/bin/python3 /opt/tautulli/Tautulli.py \
  --datadir "${DATA_DIR}" \
  --config "${DATA_DIR}/config.ini" \
  --port "${TAUTULLI_PORT:-8181}" \
  --nolaunch
