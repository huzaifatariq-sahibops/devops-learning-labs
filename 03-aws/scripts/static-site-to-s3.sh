#!/usr/bin/env bash
# Host a static website on S3: create the bucket, allow public reads, upload, print the URL.
# Usage: ./static-site-to-s3.sh <bucket-name> <site_folder> [region]
set -euo pipefail
bucket="${1:?bucket}"; site="${2:?folder with index.html}"; region="${3:-us-east-1}"
export AWS_DEFAULT_REGION="$region"
here="$(cd "$(dirname "$0")" && pwd)"

if [[ "$region" == "us-east-1" ]]; then
  aws s3api create-bucket --bucket "$bucket"
else
  aws s3api create-bucket --bucket "$bucket" --create-bucket-configuration LocationConstraint="$region"
fi
aws s3api put-public-access-block --bucket "$bucket" --public-access-block-configuration \
  BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=false,RestrictPublicBuckets=false
sed "s/YOUR-BUCKET-NAME/$bucket/" "$here/../policies/s3-public-read-website.json" > /tmp/policy.json
aws s3api put-bucket-policy --bucket "$bucket" --policy file:///tmp/policy.json
aws s3 website "s3://$bucket" --index-document index.html
aws s3 sync "$site" "s3://$bucket"
echo "http://$bucket.s3-website-$region.amazonaws.com"
