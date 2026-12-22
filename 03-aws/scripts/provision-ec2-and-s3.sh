#!/usr/bin/env bash
# Provision a lab: a key pair, a security group that allows SSH from my IP only,
# one tagged t2.micro EC2 instance and one S3 bucket. Prints the ids for clean-up.
# Usage: ./provision-ec2-and-s3.sh <name> [region]
set -euo pipefail

name="${1:?name for the lab}"
region="${2:-us-east-1}"
export AWS_DEFAULT_REGION="$region"

my_ip="$(curl -s https://checkip.amazonaws.com)/32"
ami="$(aws ssm get-parameter \
  --name /aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id \
  --query Parameter.Value --output text)"

aws ec2 create-key-pair --key-name "$name-key" --query KeyMaterial --output text > "$name-key.pem"
chmod 600 "$name-key.pem"

sg_id="$(aws ec2 create-security-group --group-name "$name-sg" \
  --description "SSH from my IP only" --query GroupId --output text)"
aws ec2 authorize-security-group-ingress --group-id "$sg_id" --protocol tcp --port 22 --cidr "$my_ip"

instance_id="$(aws ec2 run-instances --image-id "$ami" --instance-type t2.micro \
  --key-name "$name-key" --security-group-ids "$sg_id" \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$name},{Key=AutoStop,Value=true}]" \
  --query 'Instances[0].InstanceId' --output text)"
aws ec2 wait instance-running --instance-ids "$instance_id"
public_ip="$(aws ec2 describe-instances --instance-ids "$instance_id" \
  --query 'Reservations[0].Instances[0].PublicIpAddress' --output text)"

bucket="$name-$(date +%s)"
if [[ "$region" == "us-east-1" ]]; then
  aws s3api create-bucket --bucket "$bucket"
else
  aws s3api create-bucket --bucket "$bucket" --create-bucket-configuration LocationConstraint="$region"
fi

echo "Instance: $instance_id  ssh -i $name-key.pem ubuntu@$public_ip"
echo "Bucket:   s3://$bucket"
echo "Clean up: ./cleanup-lab.sh $name $instance_id $sg_id $bucket $region"
