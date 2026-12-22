# Push images to Docker Hub, GitHub Container Registry and Amazon ECR

```bash
# Docker Hub
docker login -u <user>
docker tag flask-demo:secure <user>/flask-demo:1.0
docker push <user>/flask-demo:1.0

# GitHub Container Registry (token with write:packages, read from a file, never typed into history)
docker login ghcr.io -u <github-user> --password-stdin < ~/.ghcr_token
docker tag flask-demo:secure ghcr.io/<github-user>/flask-demo:1.0
docker push ghcr.io/<github-user>/flask-demo:1.0

# Amazon ECR
aws ecr create-repository --repository-name flask-demo
aws ecr get-login-password --region us-east-1 \
  | docker login --username AWS --password-stdin <account-id>.dkr.ecr.us-east-1.amazonaws.com
docker tag flask-demo:secure <account-id>.dkr.ecr.us-east-1.amazonaws.com/flask-demo:1.0
docker push <account-id>.dkr.ecr.us-east-1.amazonaws.com/flask-demo:1.0
```

Tags: a version or the git commit SHA for every build, never only `latest`, so a deployment can be traced and rolled back.
