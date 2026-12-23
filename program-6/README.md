# 6. Publish to Docker Hub and GitHub Container Registry

## Ubuntu quick start

After extracting the GitHub ZIP in Downloads, paste this into Bash.

```bash
bash ~/Downloads/Devops-Lab-main/program-6/run.sh
```

Inside this folder use `bash run.sh`. Enter usernames to publish latest, or press Enter to skip each destination. Use an empty owner/repo for the optional standalone Git push. The Actions workflow remains in the original shared repo.

The manual steps below are an alternative. Skip them if the script already ran.

Use Bash in `program-6` with Docker running.

## Run

```bash
read -p "Docker Hub username: " DH
read -p "Lowercase GitHub username: " GH
docker build -t program-6 .
docker tag program-6 "$DH/program-6:latest"
docker login -u "$DH"
docker push "$DH/program-6:latest"
docker tag program-6 "ghcr.io/$GH/program-6:latest"
docker login ghcr.io -u "$GH"
docker push "ghcr.io/$GH/program-6:latest"
```

## Check

Create your Docker Hub repository first. Enter each registry token only at its password prompt. Check the latest tag in Docker Hub and GitHub Packages.

## Automatic build

Use the shared repository layout. The workflow in .github/workflows at the repository root builds program-6 on pushes to main that change this folder. Configure repository Actions secrets DOCKERHUB_USERNAME and DOCKERHUB_TOKEN with Docker Hub push access. The automated job publishes to Docker Hub. GHCR is a separate manual demonstration.

From the repo root after editing program-6/index.js run

```bash
git add program-6/index.js
git commit -m "Update program 6 greeting"
git push origin main
```

Without secrets the publish step exits early. Check Actions for a successful run and compare the new image digest on Docker Hub. Never commit tokens.

## Clean up after the demo

```bash
docker logout
docker logout ghcr.io
```
