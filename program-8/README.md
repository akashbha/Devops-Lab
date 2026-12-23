# 8. Run a Node.js Pod from YAML

## Ubuntu quick start

After extracting the GitHub ZIP in Downloads, paste this into Bash.

```bash
bash ~/Downloads/Devops-Lab-main/program-8/run.sh
```

Inside this folder use `bash run.sh`. Keep the terminal open while testing localhost:3000. Press Ctrl+C to stop forwarding.

The manual steps below are an alternative. Skip them if the script already ran.

Use Bash in `program-8` with Docker running. Install Minikube and kubectl. Check that the current context is your own lab cluster.

## Run

```bash
minikube start
minikube status
kubectl config current-context
kubectl apply -f nodejs-configmap.yaml
kubectl apply -f nodejs-pod.yaml
kubectl get pods
kubectl wait --for=condition=Ready pod/program-8 --timeout=180s
kubectl port-forward pod/program-8 3000:3000
```

## Check

Open http://localhost:3000 and expect Hello from Node.js running inside Kubernetes! Press Ctrl+C after testing. The Pod mounts the copy of server.js in the ConfigMap. Keep both copies identical.



## Clean up after the demo

```bash
kubectl delete -f nodejs-pod.yaml -f nodejs-configmap.yaml
```
