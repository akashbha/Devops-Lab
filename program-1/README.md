# 1. Build a custom Flask image

## Ubuntu quick start

After extracting the GitHub ZIP in Downloads, paste this into Bash.

```bash
bash ~/Downloads/Devops-Lab-main/program-1/run.sh
```

Inside this folder use `bash run.sh`. Use the printed container ID for cleanup. If the port is busy, prefix the command with `PORT=5051 `.

The manual steps below are an alternative. Skip them if the script already ran.

Use Bash in `program-1` with Docker running.

## Run

```bash
docker build -t program-1 .
docker images program-1
docker run -d --name lab1 -p 5000:5000 program-1
docker ps
docker logs lab1
```

## Check

Open http://localhost:5000 and expect **Hello, Docker!**. Stop the other Flask lab first if port 5000 is busy.

The image packages Python and Flask. The container runs the Flask CLI using ENV settings.

## Clean up after the demo

```bash
docker stop lab1
docker rm lab1
docker image rm program-1
```
