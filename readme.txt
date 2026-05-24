# Terraform AWS Infrastructure Project

This project provisions AWS infrastructure using Terraform, including:

* EC2 Instance
* Security Group
* AWS Key Pair

The infrastructure is designed to automate the deployment of a secure and scalable EC2 environment on AWS.

---

# Prerequisites

Before running this project, ensure you have:

* An AWS account
* Terraform installed
* AWS CLI configured (optional but recommended)
* Valid AWS Access Key and Secret Key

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

* `TF_VAR_` is a Terraform convention used to pass variables from environment variables.
* These variables remain available only for the current PowerShell session.
* To make them persistent, you can add them to your PowerShell profile.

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

## Format Terraform configuration files

```bash
terraform fmt
```

## Validate Configuration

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

# Resources Created

This Terraform project creates:

* AWS EC2 Instance
* Security Group with custom rules
* AWS Key Pair for SSH access

---

# Best Practices Followed

* Sensitive credentials removed from code
* Environment variables used for secret management
* Infrastructure as Code (IaC) approach
* Modular and reusable Terraform configuration

---

# Important Note

Always terminate unused AWS resources to avoid unexpected billing charges.
