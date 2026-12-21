# 10. Monitor Kubernetes with the dashboard and CLI

Use Bash in `program-10` with Docker running. Install Minikube and kubectl. Check that the current context is your own lab cluster.

## Run

```bash
minikube start --cpus=2 --memory=4096
minikube status
kubectl config current-context
kubectl apply -f deployment.yaml
kubectl rollout status deployment/nginx-deployment
kubectl get deployments
kubectl get pods
kubectl apply -f service.yaml
kubectl get nodes
kubectl get svc
kubectl logs -l app=nginx
kubectl describe pods -l app=nginx
minikube dashboard
```

## Check

Keep the dashboard terminal open. Compare the two Running pods, their events and logs with the CLI. The Service selector matches the pod label app=nginx. In another terminal run the following. Allow time for metrics collection. The browser should show Welcome to nginx!

```bash
minikube addons enable metrics-server
kubectl top nodes
kubectl top pods
minikube service nginx-service
```



## Clean up after the demo

```bash
kubectl delete -f service.yaml -f deployment.yaml
```
