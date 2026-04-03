# Month One Terraform Assessment

## 📌 Overview

This project provisions a secure and highly available AWS infrastructure using Terraform.

It demonstrates best practices such as:

* Network isolation using public and private subnets
* Secure access via a Bastion host
* Load balancing across web servers
* Infrastructure as Code (IaC) using Terraform

---

## 🏗️ Architecture

* VPC with CIDR block **10.0.0.0/16**
* 2 Public Subnets (for Bastion & Load Balancer)
* 2 Private Subnets (for Web & DB servers)
* Internet Gateway & NAT Gateways
* Application Load Balancer (ALB)
* Bastion Host (public access)
* 2 Web Servers (private)
* 1 Database Server (private - PostgreSQL)

### 🔁 Traffic Flow

Internet → ALB → Web Servers → Database

---

## ⚙️ Prerequisites

Ensure the following are installed:

* Terraform (>= 1.0)
* AWS CLI
* AWS Account

Configure AWS credentials:

```bash
aws configure
```

You also need:

* An existing EC2 Key Pair in AWS

---

## 📁 Project Structure

```
terraform-assessment/
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── user_data/
│   ├── web_server_setup.sh
│   └── db_server_setup.sh
└── README.md
```

---

## 🔐 Variables

Sensitive data (like passwords) is NOT stored in the repository.

Example variables:

```hcl
region               = "eu-west-2"
instance_type_micro  = "t3.micro"
instance_type_small  = "t3.small"
key_name             = "your-key-name"
my_ip                = "your-ip/32"
```

---

## 🚀 Deployment Steps

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/month-one-assessment.git
cd month-one-assessment
```

---

### 2. Initialize Terraform

```bash
terraform init
```

---

### 3. Set Sensitive Variable (Password)

```bash
export TF_VAR_instance_password="YourStrongPassword"
```

---

### 4. Apply Terraform

```bash
terraform apply
```

You will be prompted to enter:

* `key_name`
* `my_ip`

---

## 📤 Outputs

After deployment, Terraform will display:

* VPC ID
* Load Balancer DNS Name
* Bastion Public IP

---

## 🔗 Accessing the Infrastructure

### 🌐 Web Access via Load Balancer

Open in your browser:

```
http://<ALB_DNS_NAME>
```

Refreshing the page should show different instance IDs (load balancing working).

---

### 🔐 SSH Access to Bastion

```bash
ssh ec2-user@<BASTION_PUBLIC_IP>
```

---

### 🔁 SSH to Private Servers (from Bastion)

```bash
ssh ec2-user@<PRIVATE_IP>
```

Use the password set via environment variable.

---

### 🗄️ Connect to PostgreSQL

On the DB server:

```bash
psql -U postgres
```

---

## 🧹 Destroy Infrastructure

To avoid AWS charges:

```bash
terraform destroy
```

---

## 📸 Deployment Evidence

Include screenshots of:

* Terraform plan
* Terraform apply completion
* AWS Console showing resources
* Load Balancer serving web pages
* SSH via Bastion host
* SSH to Web and DB servers
* PostgreSQL connection

Store them in:

```
evidence/
```

---

## ⚠️ Important Notes

* Do NOT commit sensitive data (passwords, secrets)
* Use environment variables for secrets
* Restrict SSH access to your IP only
* Ensure proper cleanup after use to avoid billing

---

