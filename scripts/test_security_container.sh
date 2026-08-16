#!/usr/bin/env bash
set -euo pipefail

image_ref="${1:-jayadeyemi/sds-middleware:security-clean}"
container_name="sds-middleware-security-test"

cleanup() {
  docker rm -f "${container_name}" >/dev/null 2>&1 || true
}
trap cleanup EXIT

test "$(docker image inspect "${image_ref}" --format '{{.Config.User}}')" = "10001:10001"

docker run --detach --rm \
  --name "${container_name}" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges \
  --tmpfs /tmp:rw,noexec,nosuid,nodev,size=16m \
  --tmpfs /app/staging:rw,noexec,nosuid,nodev,size=16m \
  "${image_ref}" >/dev/null

for _ in $(seq 1 30); do
  if docker exec "${container_name}" python -c \
    "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/', timeout=2).read()" \
    >/dev/null 2>&1; then
    exit 0
  fi
  sleep 1
done

docker logs "${container_name}" >&2
exit 1
