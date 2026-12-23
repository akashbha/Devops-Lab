# 3. Run a Dockerized Python app

## Ubuntu quick start

After extracting the GitHub ZIP in Downloads, paste this into Bash.

```bash
bash ~/Downloads/Devops-Lab-main/program-3/run.sh
```

Inside this folder use `bash run.sh`. Use the printed container ID for cleanup. If the port is busy, prefix the command with `PORT=5051 `.

The manual steps below are an alternative. Skip them if the script already ran.

Use Bash in `program-3` with Docker running.

## Run

```bash
docker build -t program-3 .
docker images program-3
docker run -d --name lab3 -p 5000:5000 program-3
docker ps
docker logs lab3
```

## Check

Open http://localhost:5000 and expect **Hello from Simple Flask Docker!**. Stop the other Flask lab first if port 5000 is busy.

The image packages Python and Flask. The container runs app.py directly using its main block.

## Clean up after the demo

```bash
docker stop lab3
docker rm lab3
docker image rm program-3
```
