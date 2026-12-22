# 03 AWS: IAM, EC2, EBS, S3, EventBridge and the AWS CLI

| Topic | What I did | File |
|---|---|---|
| Account and IAM | Secured the root user, created IAM users and groups, attached managed policies, tested read-only access | [ec2-read-only-group.md](policies/ec2-read-only-group.md) |
| EC2 | Launched Ubuntu servers, key pairs, security groups, SSH, served a web page with Nginx | [web-app-on-ec2.md](web-app-on-ec2.md) |
| EBS | Attached, formatted and mounted a volume, persistent mount in fstab | [../01-linux-administration/ebs-volume.md](../01-linux-administration/ebs-volume.md) |
| S3 | Buckets, uploads, bucket policy for public read, static website hosting | [static-site-to-s3.sh](scripts/static-site-to-s3.sh) |
| AWS CLI | Installed v2, `aws configure`, launched EC2 and created S3 buckets from Bash, waited on states, cleaned up | [provision-ec2-and-s3.sh](scripts/provision-ec2-and-s3.sh), [cleanup-lab.sh](scripts/cleanup-lab.sh), [instance-control.sh](scripts/instance-control.sh) |
| Backups to S3 | tar.gz + `aws s3 sync` (only new or changed files upload) | [backup-to-s3.sh](scripts/backup-to-s3.sh) |
| EventBridge | Scheduled auto-stop of tagged lab instances with a least-privilege role | [eventbridge-auto-stop.md](eventbridge-auto-stop.md) |

Every lab resource was deleted after the exercise. The scripts never hold keys: credentials come from `aws configure`.
