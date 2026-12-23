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
k apply -f nodejs-configmap.yaml
k apply -f nodejs-pod.yaml
k wait --for=condition=Ready pod/program-8 --timeout=180s
k get pods
echo "Open http://localhost:3000"
k port-forward pod/program-8 3000:3000
