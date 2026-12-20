# Automated Multi-Tier Cloud Infrastructure on AWS (Terraform)

Modular AWS Infrastructure-as-Code (IaC) project in `ap-south-1` (Mumbai) that provisions a multi-tier network, Application Load Balancer (ALB), and private compute nodes without manual console setup.

## Architecture & Key Decisions
- **Networking (`modules/vpc`):** Custom VPC, public and private subnets across 2 Availability Zones (`ap-south-1a`, `ap-south-1b`), Internet Gateway, NAT Gateway, and route tables.
- **Load Balancing & Ingress (`modules/alb`):** Internet-facing ALB, target group with health checks, HTTP listener, and restricted ALB security group.
- **Compute (`modules/compute`):** 2 private EC2 `t3.micro` Nginx nodes (no public IP) attached to the ALB target group; app security group allows HTTP strictly from the ALB security group.
- **State & Cost Hygiene:** Includes a `backend.tf` template for S3 + DynamoDB state locking; local state/cache files are ignored via `.gitignore`. All 23 resources were verified and destroyed after testing to avoid ongoing charges.

## Tech Stack
Terraform | AWS (`ap-south-1`) | Git | GitHub | Linux | Bash

## Local Validation
```powershell
$env:Path = "C:\terraform;" + $env:Path
terraform init -backend=false
terraform fmt -recursive
terraform validate
```

## Proof of Deployment & Cleanup
- ![Terraform Apply](screenshots/01-terraform-apply.png)
- ![VPC](screenshots/02-vpc-console.png)
- ![EC2 Instances](screenshots/03-ec2-instances.png)
- ![ALB](screenshots/04-alb-active.png)
- ![Node 1](screenshots/05-app-node1.png)
- ![Node 2](screenshots/06-app-node2.png)
- ![Terraform Destroy](screenshots/07-terraform-destroy.png)
