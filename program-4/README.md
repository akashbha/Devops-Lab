# 4. Build an app tracked by Git

## Ubuntu quick start

After extracting the GitHub ZIP in Downloads, paste this into Bash.

```bash
bash ~/Downloads/Devops-Lab-main/program-4/run.sh
```

Inside this folder use `bash run.sh`. Use the printed container ID for cleanup. If the port is busy, prefix the command with `PORT=5051 `. Enter an empty GitHub owner/repo to publish a standalone copy, or press Enter to skip.

The manual steps below are an alternative. Skip them if the script already ran.

Use Bash in `program-4` with Docker running.

## Run

```bash
npm ci
docker build -t program-4 .
docker run -d --name lab4 -p 3000:3000 program-4
docker logs lab4
```

## Check

Open http://localhost:3000 and expect **Hello from Git + Docker Integration!**. Run one Node lab at a time.

## Git demonstration

Replace YOUR_USER and YOUR_REPO. Use a fresh standalone copy for these commands. In the shared repo use its existing remote and commit from the root instead.

```bash
# For a standalone copy in a fresh folder with an empty GitHub repo
git init -b main
git add .
git commit -m "Add containerized Node app"
git remote add origin https://github.com/YOUR_USER/YOUR_REPO.git
git push -u origin main
git rev-parse --short HEAD
docker build -t program-4:$(git rev-parse --short HEAD) .
```

Check the same commit on GitHub. The tag identifies the source revision.

## Clean up after the demo

```bash
docker stop lab4
docker rm lab4
docker image rm program-4
```
