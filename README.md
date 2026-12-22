# DevOps learning labs

[![CI](https://github.com/huzaifatariq-sahibops/devops-learning-labs/actions/workflows/ci.yml/badge.svg)](https://github.com/huzaifatariq-sahibops/devops-learning-labs/actions/workflows/ci.yml)

What I have learned and practised on the way to a DevOps role, organised by topic: Linux, Bash, AWS, Docker, CI/CD with Jenkins and AWS networking. Every folder has the scripts and configuration files from the labs, and a short note on what each one shows.

| # | Topic | Highlights |
|---|---|---|
| 00 | [Foundations](00-foundations/) | Servers and operating systems, networking, cloud models, virtualization, encryption, SDLC, Git |
| 01 | [Linux administration](01-linux-administration/) | Users, groups and permissions, archives and restores, links, services, EBS volumes, networking, log analysis with grep / awk / sed / cut |
| 02 | [Bash automation](02-bash-automation/) | Functions, error handling, cron jobs with retention, service and website checks, disk alerts |
| 03 | [AWS](03-aws/) | IAM least privilege, EC2, S3 static hosting, AWS CLI provisioning and clean-up, EventBridge auto-stop |
| 04 | [Docker](04-docker/) | Multi-stage and hardened Dockerfiles, volumes, networks, a three-tier Compose stack, Docker Hub / GHCR / ECR, ECS Fargate |
| 05 | [CI/CD with Jenkins](05-jenkins-cicd/) | Declarative and multibranch pipelines, registries, agents, shared libraries |
| 06 | [AWS networking](06-aws-networking/) | VPC, public and private subnets, NAT, bastion, load balancer, auto scaling, VPC peering |

## What CI checks on every push
- ShellCheck on every script, hadolint on every Dockerfile, JSON policies parse
- The Linux scripts run on a fresh Ubuntu runner (log report, backup and restore, users and groups)
- All Docker images build; the hardened image runs as a non-root user; the two-tier app keeps its data after the app container is replaced; the three-tier Compose stack starts healthy and answers through Nginx

The AWS and Jenkins files need an AWS account or a Jenkins server, so CI only lints them.

## Related
- [ops-evidence-stack](https://github.com/huzaifatariq-sahibops/ops-evidence-stack): a hardened Docker Compose stack with a GitHub Actions smoke test and an outage runbook
- [linux-systems-labs](https://github.com/huzaifatariq-sahibops/linux-systems-labs): Linux and networking labs with my terminal output

## How this repository was made
I completed these labs while studying, on local VMs and on AWS (every cloud resource was deleted afterwards). The files here are cleaned-up, re-runnable versions organised with help from an AI assistant (Claude); the CI above checks that they work. No credentials, account IDs or personal data are stored here.
