#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
trap 'echo "Failed at line $LINENO. Check the error above." >&2' ERR
need() {
  for tool in "$@"; do
    command -v "$tool" >/dev/null || { echo "Install $tool first." >&2; exit 1; }
  done
}
need kubectl minikube
minikube start -p minikube --cpus=2 --memory=4096
minikube status -p minikube
k() { kubectl --context=minikube "$@"; }
k apply -f deployment.yaml
k rollout status deployment/nginx-deployment --timeout=180s
k get deployments
k get pods
k apply -f service.yaml
k get nodes
k get svc
k logs -l app=nginx
k describe pods -l app=nginx
minikube addons enable metrics-server
minikube dashboard &
dashboard=$!
trap 'kill "$dashboard" 2>/dev/null || true' EXIT
minikube service nginx-service
wait "$dashboard"
