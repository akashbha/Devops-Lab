# 7. Deploy Nginx on Minikube

## Ubuntu quick start

After extracting the GitHub ZIP in Downloads, paste this into Bash.

```bash
bash ~/Downloads/Devops-Lab-main/program-7/run.sh
```

Inside this folder use `bash run.sh`. Keep the terminal open for browser access. Press Ctrl+C to finish. Labs 7 and 10 share the nginx-deployment name, so run one at a time.

The manual steps below are an alternative. Skip them if the script already ran.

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
