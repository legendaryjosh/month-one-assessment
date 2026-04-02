# Terraform AWS Infrastructure Project

## Overview
This project provisions a highly available AWS infrastructure using Terraform.

## Architecture
- VPC with public and private subnets across 2 AZs
- Bastion host for secure access
- Web servers in private subnets
- PostgreSQL database server
- NAT Gateways for outbound internet
- Application Load Balancer for traffic distribution

## Prerequisites
- AWS account
- Terraform installed
- AWS CLI configured
- SSH key pair created in AWS

## Deployment Steps

1. Clone repository:
```bash
git clone <repository-url>
cd terraform-assessment
```

2. Initialize Terraform:
```bash
terraform init
```

3. Review the plan:
```bash
terraform plan -var="my_ip=[YOUR_IP_ADDRESS]" -var="key_name=[YOUR_KEY_PAIR]"
```

4. Apply the configuration:
```bash
terraform apply -var="my_ip=[YOUR_IP_ADDRESS]" -var="key_name=[YOUR_KEY_PAIR]"
```

5. Access the application:
```bash
# Get the ALB DNS name from the output
terraform output alb_dns_name

# Access via browser: http://<alb_dns_name>
```

6. SSH into bastion:
```bash
ssh -i <key.pem> ec2-user@<bastion_ip>
```

## Cleanup
```bash
terraform destroy -var="my_ip=[YOUR_IP_ADDRESS]" -var="key_name=[YOUR_KEY_PAIR]"
```
# month-one-assessment
# month-one-assessment
