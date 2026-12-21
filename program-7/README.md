# 7. Deploy Nginx on Minikube

Use Bash in `program-7` with Docker running. Install Minikube and kubectl. Check that the current context is your own lab cluster.

## Run

```bash
minikube start
minikube status
kubectl config current-context
kubectl apply -f nginx-deployment.yaml
kubectl rollout status deployment/nginx-deployment
kubectl get deployments
kubectl get pods
kubectl expose deployment nginx-deployment --type=NodePort --port=80
kubectl get services
minikube service nginx-deployment
```

## Check

Expect two ready pods and Welcome to nginx! Keep any tunnel running. In another terminal try `kubectl scale deployment nginx-deployment --replicas=3` and check `kubectl get pods`. A Deployment maintains the replica count.



## Clean up after the demo

```bash
kubectl delete service nginx-deployment
kubectl delete -f nginx-deployment.yaml
```
