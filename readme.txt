````markdown
# Terraform AWS Infrastructure Project

This project provisions AWS infrastructure on AWS using Terraform, including:

- EC2 Instance
- Security Group
- AWS Key Pair

The infrastructure is designed to automate the deployment of a secure and scalable EC2 environment using Infrastructure as Code (IaC).

---

# Features

- Automated AWS infrastructure provisioning
- Secure SSH access using AWS Key Pair
- Security Group configuration for controlled access
- Automated NGINX installation using bootstrap script
- Environment variable-based credential management
- Infrastructure provisioning using Terraform

---

# Prerequisites

Before running this project, ensure you have:

- An AWS account
- Terraform installed
- AWS CLI configured (optional but recommended)
- Valid AWS Access Key and Secret Key

---

# Security Notice

For security reasons, AWS credentials are **not hardcoded** in the Terraform files.

Instead, AWS credentials are configured using **environment variables**.

---

# Setting Environment Variables

## Windows (PowerShell)

Use the following commands to set AWS credentials temporarily:

```powershell
$env:TF_VAR_access_key="your_aws_access_key"
$env:TF_VAR_secret_key="your_aws_secret_key"
```

### Note

- `TF_VAR_` is a Terraform convention used to pass variables from environment variables.
- These variables remain available only for the current PowerShell session.
- To make them persistent, you can add them to your PowerShell profile.

---

## Linux / macOS

Use the following commands in the terminal:

```bash
export TF_VAR_access_key="your_aws_access_key"
export TF_VAR_secret_key="your_aws_secret_key"
```

---

# Terraform Commands

## Initialize Terraform

```bash
terraform init
```

## Format Terraform Configuration Files

```bash
terraform fmt
```

## Validate Terraform Configuration

```bash
terraform validate
```

## Preview Infrastructure Changes

```bash
terraform plan
```

## Deploy Infrastructure

```bash
terraform apply
```

## Destroy Infrastructure

```bash
terraform destroy
```

---

# Automated Server Provisioning

This project automatically provisions and configures the EC2 instance using a bootstrap shell script.

The script performs the following tasks automatically after instance creation:

- Updates Ubuntu package repositories
- Installs NGINX web server
- Deploys a custom web page

## Bootstrap Script

```bash
#!/bin/bash

apt-get update
apt-get install nginx -y

echo "Hi Raahul Sharma" > /var/www/html/index.nginx-debian.html
```

---

# Deployment Result

After successful deployment:

- EC2 instance is provisioned automatically
- NGINX web server is installed and started
- Accessing the EC2 public IP in a browser displays:

```text
Hi Raahul Sharma
```

---

# Resources Created

This Terraform project creates:

- AWS EC2 Instance
- AWS Security Group
- AWS Key Pair

---

# Best Practices Followed

- Sensitive credentials removed from source code
- Environment variables used for secret management
- Infrastructure as Code (IaC) implementation
- Automated server provisioning
- Reusable and modular Terraform configuration

---

# Important Note

Always terminate unused AWS resources to avoid unexpected billing charges.
````
