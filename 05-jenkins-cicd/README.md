# 05 CI/CD with Jenkins (and GitHub Actions)

| Topic | File |
|---|---|
| Installing Jenkins on EC2 with Java and Docker, first admin login, plugins (Git, Pipeline, Docker Pipeline) | [install-jenkins.sh](install-jenkins.sh) |
| Declarative pipeline: checkout, test, build, deploy, `post` actions | [Jenkinsfile.declarative](pipelines/Jenkinsfile.declarative) |
| Build and push to Docker Hub with commit tags, credentials from the Jenkins store | [Jenkinsfile.dockerhub](pipelines/Jenkinsfile.dockerhub) |
| Three-tier app with Docker Compose, images to GitHub Container Registry | [Jenkinsfile.compose-ghcr](pipelines/Jenkinsfile.compose-ghcr) |
| Push to Amazon ECR using the server's IAM role | [Jenkinsfile.ecr](pipelines/Jenkinsfile.ecr) |
| Multibranch pipeline: dev, staging and production on separate agents, approval before production | [Jenkinsfile.multibranch](pipelines/Jenkinsfile.multibranch) |
| Agents and labels | [agents.md](agents.md) |
| Shared library: reusable `buildImage`, `pushImage`, `deployContainer` steps | [shared-library/](shared-library/) |

Webhooks: GitHub sends a push event to `http://<jenkins>/github-webhook/` so builds start on every push.

This repository's own checks run on **GitHub Actions** ([ci.yml](../.github/workflows/ci.yml)): ShellCheck, Dockerfile lint, image builds and a Compose smoke test.
