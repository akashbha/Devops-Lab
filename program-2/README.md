# 2. Multi-stage Node build

## Ubuntu quick start

After extracting the GitHub ZIP in Downloads, paste this into Bash.

```bash
bash ~/Downloads/Devops-Lab-main/program-2/run.sh
```

Inside this folder use `bash run.sh`. Use the printed container ID for cleanup. If the port is busy, prefix the command with `PORT=5051 `.

The manual steps below are an alternative. Skip them if the script already ran.

Use Bash in `program-2` with Docker running.

## Run

```bash
npm ci
docker build -t program-2 .
docker run -d --name lab2 -p 3000:3000 program-2
docker logs lab2
```

## Check

Open http://localhost:3000 and expect **Hello from multi-stage Docker!**. Run one Node lab at a time.

The builder copies src to dist. The final image runs dist/index.js.

## Clean up after the demo

```bash
docker stop lab2
docker rm lab2
docker image rm program-2
```
