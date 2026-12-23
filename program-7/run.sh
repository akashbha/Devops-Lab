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
k apply -f nginx-deployment.yaml
k rollout status deployment/nginx-deployment --timeout=180s
k get deployments
k get pods
k expose deployment nginx-deployment --type=NodePort --port=80 --dry-run=client -o yaml | k apply -f -
k get svc
minikube service nginx-deployment
