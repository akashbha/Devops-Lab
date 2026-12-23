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
docker build -t program-4 .
port=${PORT:-3000}
id=$(docker run -d --label devops.lab=4 -p "127.0.0.1:$port:3000" program-4)
echo "To stop and remove this container: docker rm -f $id"
url="http://localhost:$port"
echo "$url"
curl --retry 15 --retry-connrefused --retry-delay 1 -fsS "$url" || { docker logs "$id"; exit 1; }
echo
need git
read -rp "New empty GitHub repository (owner/repo, Enter to skip upload): " repo
if [[ -n "$repo" ]]; then
  [[ "$repo" =~ ^[a-zA-Z0-9_-]+/[a-zA-Z0-9_.-]+$ ]] || { echo "Use owner/repo"; exit 1; }
  tmp=$(mktemp -d)
  echo "Standalone project: $tmp"
  cp Dockerfile index.js package*.json .gitignore .dockerignore README.md run.sh "$tmp/"
  (
    cd "$tmp"
    git init -b main
    for key in name email; do
      if ! git config --get "user.$key" >/dev/null; then
        read -rp "Git $key: " value
        git config "user.$key" "$value"
      fi
    done
    git add .
    git commit -m "Add DevOps program 4"
    git remote add origin "https://github.com/$repo.git"
    git -c credential.helper= push -u origin main
  )
fi
