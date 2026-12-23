# 9. Filter pods by namespace and label

## Ubuntu quick start

After extracting the GitHub ZIP in Downloads, paste this into Bash.

```bash
bash ~/Downloads/Devops-Lab-main/program-9/run.sh
```

Inside this folder use `bash run.sh`. Expect two Pods in each namespace and one result per filter.

The manual steps below are an alternative. Skip them if the script already ran.

Use Bash in `program-9` with Docker running. Install Minikube and kubectl. Check that the current context is your own lab cluster.

## Run

```bash
minikube start
minikube status
kubectl config current-context
kubectl apply -f namespaces.yaml
kubectl apply -f pods.yaml
kubectl get pods -n dev --show-labels
kubectl get pods -n prod --show-labels
kubectl get pods -n dev -l app=frontend
kubectl get pods -n prod -l app=backend
```

## Check

Expect two pods per namespace and one per filtered command. The same name can appear in different namespaces. Use -n for namespace and lowercase -l for label. Leave shared namespaces intact.



## Clean up after the demo

```bash
kubectl delete -f pods.yaml
```
