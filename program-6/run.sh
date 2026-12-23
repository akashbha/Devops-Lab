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
docker build -t program-6 .
docker images program-6
read -rp "Docker Hub username (Enter to skip publishing latest): " dh
read -rp "Lowercase GitHub owner (Enter to skip GHCR latest): " gh
(
  cfg=$(mktemp -d)
  trap 'rm -rf -- "$cfg"' EXIT
  export DOCKER_CONFIG="$cfg"
  if [[ -n "$dh" ]]; then
    docker tag program-6 "$dh/program-6:latest"
    docker login -u "$dh"
    docker push "$dh/program-6:latest"
  fi
  if [[ -n "$gh" ]]; then
    docker tag program-6 "ghcr.io/$gh/program-6:latest"
    docker login ghcr.io -u "$gh"
    docker push "ghcr.io/$gh/program-6:latest"
  fi
)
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
    git commit -m "Add DevOps program 6"
    git remote add origin "https://github.com/$repo.git"
    git -c credential.helper= push -u origin main
  )
fi
