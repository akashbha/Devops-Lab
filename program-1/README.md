# 1. Build a custom Flask image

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
