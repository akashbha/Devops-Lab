#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
trap 'echo "Failed at line $LINENO. Check the error above." >&2' ERR
need() {
  for tool in "$@"; do
    command -v "$tool" >/dev/null || { echo "Install $tool first." >&2; exit 1; }
  done
}
need docker
docker info >/dev/null
need curl
docker build -t program-2 .
port=${PORT:-3000}
id=$(docker run -d --label devops.lab=2 -p "127.0.0.1:$port:3000" program-2)
echo "To stop and remove this container: docker rm -f $id"
url="http://localhost:$port"
echo "$url"
curl --retry 15 --retry-connrefused --retry-delay 1 -fsS "$url" || { docker logs "$id"; exit 1; }
echo
