#!/usr/bin/env bash
# Install AWS CLI v2 on Ubuntu, then run `aws configure` with an IAM user's access key.
set -euo pipefail
sudo apt-get update
sudo apt-get install -y unzip curl
tmp="$(mktemp -d)"
curl -sSfL "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "$tmp/awscliv2.zip"
unzip -q "$tmp/awscliv2.zip" -d "$tmp"
sudo "$tmp/aws/install" --update
aws --version
echo "Next: aws configure   (region, output json; never commit the keys)"
