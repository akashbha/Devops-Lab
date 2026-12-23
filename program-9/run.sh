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
minikube start -p minikube
minikube status -p minikube
k() { kubectl --context=minikube "$@"; }
k apply -f namespaces.yaml
k apply -f pods.yaml
for ns in dev prod; do
  k wait -n "$ns" --for=condition=Ready pod/frontend-pod pod/backend-pod --timeout=180s
  k get pods -n "$ns" --show-labels
done
k get pods -n dev -l app=frontend
k get pods -n prod -l app=backend
