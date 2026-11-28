#!/usr/bin/env bash
set -euo pipefail
PORT="${TAUTULLI_PORT:-8181}"
CODE="$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "http://127.0.0.1:${PORT}/status" || true)"
case "${CODE}" in
  200|302|303|401) exit 0 ;;
  *) exit 1 ;;
esac
