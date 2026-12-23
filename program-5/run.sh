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
docker compose version
docker compose up -d --build
docker compose ps
echo "Waiting for Jenkins at http://localhost:8080"
need curl
curl -fsSL --retry 90 --retry-connrefused --retry-delay 2 http://localhost:8080/login >/dev/null
echo "Open http://localhost:8080"
echo "First setup only: run docker exec jenkins-ci cat /var/jenkins_home/secrets/initialAdminPassword"
cat Jenkinsfile
