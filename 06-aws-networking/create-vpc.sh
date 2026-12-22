#!/usr/bin/env bash
# Build a two-AZ VPC from the CLI: public subnets (internet gateway) and private subnets (NAT gateway).
# The NAT gateway costs money per hour: run teardown as soon as the lab is done.
# Usage: ./create-vpc.sh <name> [region]
set -euo pipefail
name="${1:?name}"; export AWS_DEFAULT_REGION="${2:-us-east-1}"

tag() { echo "ResourceType=$1,Tags=[{Key=Name,Value=$name-$2}]"; }
mapfile -t azs < <(aws ec2 describe-availability-zones --query 'AvailabilityZones[0:2].ZoneName' --output text | tr '\t' '\n')

vpc=$(aws ec2 create-vpc --cidr-block 10.0.0.0/16 --tag-specifications "$(tag vpc vpc)" \
  --query Vpc.VpcId --output text)
aws ec2 modify-vpc-attribute --vpc-id "$vpc" --enable-dns-hostnames

pub1=$(aws ec2 create-subnet --vpc-id "$vpc" --cidr-block 10.0.1.0/24 --availability-zone "${azs[0]}" \
  --tag-specifications "$(tag subnet public-a)" --query Subnet.SubnetId --output text)
pub2=$(aws ec2 create-subnet --vpc-id "$vpc" --cidr-block 10.0.2.0/24 --availability-zone "${azs[1]}" \
  --tag-specifications "$(tag subnet public-b)" --query Subnet.SubnetId --output text)
priv1=$(aws ec2 create-subnet --vpc-id "$vpc" --cidr-block 10.0.11.0/24 --availability-zone "${azs[0]}" \
  --tag-specifications "$(tag subnet private-a)" --query Subnet.SubnetId --output text)
priv2=$(aws ec2 create-subnet --vpc-id "$vpc" --cidr-block 10.0.12.0/24 --availability-zone "${azs[1]}" \
  --tag-specifications "$(tag subnet private-b)" --query Subnet.SubnetId --output text)
for s in "$pub1" "$pub2"; do aws ec2 modify-subnet-attribute --subnet-id "$s" --map-public-ip-on-launch; done

igw=$(aws ec2 create-internet-gateway --tag-specifications "$(tag internet-gateway igw)" \
  --query InternetGateway.InternetGatewayId --output text)
aws ec2 attach-internet-gateway --vpc-id "$vpc" --internet-gateway-id "$igw"

public_rt=$(aws ec2 create-route-table --vpc-id "$vpc" --tag-specifications "$(tag route-table public-rt)" \
  --query RouteTable.RouteTableId --output text)
aws ec2 create-route --route-table-id "$public_rt" --destination-cidr-block 0.0.0.0/0 --gateway-id "$igw" >/dev/null
for s in "$pub1" "$pub2"; do aws ec2 associate-route-table --route-table-id "$public_rt" --subnet-id "$s" >/dev/null; done

eip=$(aws ec2 allocate-address --domain vpc --query AllocationId --output text)
nat=$(aws ec2 create-nat-gateway --subnet-id "$pub1" --allocation-id "$eip" \
  --tag-specifications "$(tag natgateway nat)" --query NatGateway.NatGatewayId --output text)
aws ec2 wait nat-gateway-available --nat-gateway-ids "$nat"

private_rt=$(aws ec2 create-route-table --vpc-id "$vpc" --tag-specifications "$(tag route-table private-rt)" \
  --query RouteTable.RouteTableId --output text)
aws ec2 create-route --route-table-id "$private_rt" --destination-cidr-block 0.0.0.0/0 --nat-gateway-id "$nat" >/dev/null
for s in "$priv1" "$priv2"; do aws ec2 associate-route-table --route-table-id "$private_rt" --subnet-id "$s" >/dev/null; done

cat <<OUT
VPC        $vpc (10.0.0.0/16)
Public     $pub1 $pub2  -> $igw
Private    $priv1 $priv2 -> $nat
Teardown:  delete NAT gateway $nat, release $eip, then subnets, route tables, detach and delete $igw, delete $vpc
OUT
