## AWS Infrastracture with Terraform

![AWS Architecture Diagram](docs/Architecture.png)

## Contains

1 VPC with 2 private subnets and 2 public subnets
2 EC2 instances across 2 AZ
Application Load Balancer
RDS MySQL in private subnet
NAT Gateway
S3 backend for remote state
Security groups

## How to run

1.Clone repository
2.Configure AWS credentials
3.terraform init
4.terraform plan
5.terraform apply

## Technologies used

- Terraform
- AWS (VPC, EC2, RDS, ELB, S3, NAT Gateway)
