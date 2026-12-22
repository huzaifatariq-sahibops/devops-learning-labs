# 06 AWS networking: VPC, subnets, NAT, load balancer, auto scaling, peering

## What I practised
- Networking basics for the cloud: IP addresses, CIDR blocks, subnets, route tables, gateways, ports and security layers
- A custom **VPC** with **public and private subnets** across two Availability Zones
- **Internet gateway** for public subnets, **NAT gateway** so private servers can download updates without being reachable
- A **bastion host** to reach private servers; **security groups** (stateful, per instance) vs **network ACLs** (stateless, per subnet)
- A Flask app on private EC2 servers behind an **Application Load Balancer**
- An **Auto Scaling Group** with a launch template and user data, so the app installs itself on every new server
- **VPC peering** between an app VPC and a tools (Jenkins) VPC, with routes on both sides

## Architecture

```mermaid
flowchart LR
    user((Internet)) --> alb[Application Load Balancer<br/>public subnets A + B]
    alb --> app1[Flask EC2<br/>private subnet A]
    alb --> app2[Flask EC2<br/>private subnet B]
    admin((Me)) -- SSH 22 from my IP --> bastion[Bastion<br/>public subnet A]
    bastion -- SSH --> app1
    app1 --> nat[NAT gateway] --> igw[Internet gateway]
    subgraph ASG[Auto Scaling Group: min 2, max 4]
      app1
      app2
    end
```

```mermaid
flowchart LR
    subgraph VPC_A[App VPC 10.0.0.0/16]
      flask[Flask server, private subnet]
    end
    subgraph VPC_B[Tools VPC 10.1.0.0/16]
      jenkins[Jenkins server]
    end
    jenkins <-- VPC peering + routes both ways --> flask
```

## Files
| File | What it does |
|---|---|
| [create-vpc.sh](create-vpc.sh) | The whole VPC from the AWS CLI: 4 subnets, internet gateway, NAT gateway, route tables |
| [load-balancer-and-asg.md](load-balancer-and-asg.md) | ALB, target group health checks, launch template user data, Auto Scaling Group |
| [vpc-peering.md](vpc-peering.md) | Two VPCs, peering connection, routes, security group rules |

## What I'd tell someone new
- Non-overlapping CIDRs from the start, or peering is impossible later.
- Reach private servers with `ssh -J ubuntu@<bastion> ec2-user@<private-ip>` (jump host) instead of copying the private key onto the bastion.
- NAT gateways and load balancers bill per hour: delete them after a lab.
