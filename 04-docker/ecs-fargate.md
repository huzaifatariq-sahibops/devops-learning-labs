# Run containers on Amazon ECS with Fargate (no servers to manage)

What I did:
1. Built the images and pushed them to ECR (see [registries.md](registries.md)).
2. Created an ECS cluster (Fargate) and a task definition with the containers, their ports, CPU/memory and the `ecsTaskExecutionRole` (lets ECS pull from ECR and write logs to CloudWatch).
3. Containers in one Fargate task share the task's network, so the frontend reaches the API on `localhost:<port>`.
4. Created a service with a public IP, opened only the frontend port in the security group, and tested in the browser.
5. Read container logs in CloudWatch Logs, then scaled the service to 0 and deleted it, the cluster and the ECR images.

Before a run I cleaned local Docker space: `docker system df`, `docker system prune -af`, `docker volume prune -f`.
