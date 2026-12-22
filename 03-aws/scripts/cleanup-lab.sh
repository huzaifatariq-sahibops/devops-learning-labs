#!/usr/bin/env bash
# Delete everything provision-ec2-and-s3.sh created, so the lab stops costing money.
# Usage: ./cleanup-lab.sh <name> <instance_id> <sg_id> <bucket> [region]
set -euo pipefail
name="$1"; instance_id="$2"; sg_id="$3"; bucket="$4"
export AWS_DEFAULT_REGION="${5:-us-east-1}"

aws ec2 terminate-instances --instance-ids "$instance_id" >/dev/null
aws ec2 wait instance-terminated --instance-ids "$instance_id"
aws ec2 delete-security-group --group-id "$sg_id"
aws ec2 delete-key-pair --key-name "$name-key"
rm -f "$name-key.pem"
aws s3 rb "s3://$bucket" --force
echo "Lab $name removed."
