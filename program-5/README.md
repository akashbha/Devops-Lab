# 5. Run Jenkins with Docker Compose

## Ubuntu quick start

After extracting the GitHub ZIP in Downloads, paste this into Bash.

```bash
bash ~/Downloads/Devops-Lab-main/program-5/run.sh
```

Inside this folder use `bash run.sh`. Finish the Jenkins login and Pipeline steps under Check. The initial password stays out of the script output.

The manual steps below are an alternative. Skip them if the script already ran.

Use Bash in `program-5` with Docker running.

## Run

```bash
docker info
docker compose version
docker compose config
docker compose up -d --build
docker compose ps
docker compose logs --tail 30
docker exec jenkins-ci cat /var/jenkins_home/secrets/initialAdminPassword
```

## Check

Wait for Jenkins to start before reading the first-run password. Open http://localhost:8080, unlock locally, install suggested plugins and create an admin account. Choose New Item → Pipeline → Pipeline script. Paste Jenkinsfile, save and choose Build Now. Look for SUCCESS in Console Output. Change the search term to Missing to see a test fail.

The named volume preserves Jenkins settings. This shell job needs no host Docker socket, so the Compose file omits that mount.



## Clean up after the demo

```bash
docker compose down --rmi local
```
