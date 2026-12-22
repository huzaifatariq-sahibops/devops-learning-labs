# 04 Docker

From the first `docker run` to a hardened three-tier stack with Docker Compose, and pushing images to three registries.

## What I practised
- Docker architecture: engine, client, daemon, images, containers, registries, volumes, networks
- Writing Dockerfiles for Python (Flask, Django) and Node.js apps; layer caching; `.dockerignore`
- **Multi-stage builds** to ship only what runs, and **hardening**: non-root user, pinned base images, health checks, read-only file systems, dropped Linux capabilities
- **Volumes** (data survives container replacement) and **user-defined networks** (containers reach each other by name)
- **Docker Compose** for multi-container apps: build, depends_on with health checks, internal networks, `.env` for settings
- Pushing to **Docker Hub, GHCR and Amazon ECR**; running containers on **ECS Fargate**

| Folder / file | What it shows |
|---|---|
| [flask-app/](flask-app/) | The same app in three Dockerfiles: simple, multi-stage, hardened. `compare-images.sh` prints size and user of each |
| [two-tier/](two-tier/) | Flask + MySQL with plain `docker` commands: network, named volume, and a test that the data survives replacing the app container |
| [three-tier/](three-tier/) | Nginx (non-root) + Node.js API + MongoDB in Compose: health checks, internal database network, read-only containers, credentials from `.env` |
| [registries.md](registries.md) | Docker Hub, GHCR, ECR push |
| [ecs-fargate.md](ecs-fargate.md) | Deploying containers on ECS Fargate |

## Run the three-tier stack

```bash
cd 04-docker/three-tier
cp .env.example .env            # change the password
docker compose up -d --build --wait
curl localhost:8080/api/visits  # {"visits":1}
docker compose down             # add -v to delete the database volume
```

CI builds every image and starts the three-tier stack on each push.
