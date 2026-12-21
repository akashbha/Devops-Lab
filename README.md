# DevOps Automation · MCA2621A

Open a folder and follow its README from that directory. Run one lab at a time. Use Bash, Docker, Git and npm for the app labs, Docker Compose for Jenkins, and Minikube with kubectl for Kubernetes. Use your own local cluster. Inspect the output before cleanup.

| Lab | Practice | Success check |
|---|---|---|
| [01](program-1/) | Flask CLI in Docker | Hello, Docker! |
| [02](program-2/) | Multi-stage Express build | dist/index.js on port 3000 |
| [03](program-3/) | Python entry point | Flask on port 5000 |
| [04](program-4/) | Git and Docker | Commit and matching image tag |
| [05](program-5/) | Jenkins Compose | Green build and test stages |
| [06](program-6/) | Publish images | Registry tags and Actions run |
| [07](program-7/) | Nginx Deployment | Two pods and NodePort |
| [08](program-8/) | ConfigMap and Pod | Node greeting on port 3000 |
| [09](program-9/) | Namespaces and labels | One pod per filter |
| [10](program-10/) | Dashboard and CLI | Compare logs and pod status |

## Git commands

For a fresh checkout run

```bash
git clone https://github.com/akashbha/Devops-Lab.git
cd Devops-Lab
git log --oneline
```

After editing one exercise, replace 1 with its number and run from the repository root.

```bash
git status
git add program-1
git diff --cached --stat
git commit -m "Update program 1"
git push origin main
```

For lab 6 also stage .github/workflows/docker.yml if edited. Configure the Docker Hub secrets before publishing. Never put tokens into files or Git URLs.

## Quick viva

- A Dockerfile describes an image build. A container is an instance of an image.
- RUN executes during build. CMD supplies the default startup command.
- In a port mapping the host port comes first. EXPOSE documents a port.
- A multi-stage build can leave build tools out of the runtime image.
- Git tracks source. Registries store images. CI runs jobs on changes.
- A Pod runs containers. A Deployment maintains replicas. A Service directs traffic to matching pods.
- Use kubectl get for status, describe for events and logs for application output.
