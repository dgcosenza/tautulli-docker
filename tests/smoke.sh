#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="tautulli-smoke-$$"
VOL="tautulli-vol-$$"

cleanup() {
  docker rm -f "$CTR" >/dev/null 2>&1 || true
  docker volume rm -f "$VOL" >/dev/null 2>&1 || true
}
trap cleanup EXIT

docker volume create "$VOL" >/dev/null

docker run -d --name "$CTR" \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -v "${VOL}:/config" \
  "$IMAGE" >/dev/null

for _ in $(seq 1 40); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

[ "$(docker exec "$CTR" id -u)" = "1000" ]
CODE="$(docker exec "$CTR" curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8181/status)"
[ "$CODE" = "200" ]

if docker exec -e TAUTULLI_PORT=59999 "$CTR" /usr/local/bin/tautulli-healthcheck; then
  echo "ERROR: healthcheck passed on closed port!" >&2
  exit 1
fi
echo "==> Tautulli smoke test PASSED."
