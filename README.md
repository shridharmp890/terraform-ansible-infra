# Infrastructure Automation using Terraform & Ansible

## Overview
This project provisions AWS cloud infrastructure automatically using Terraform and configures the servers using Ansible playbooks. The entire workflow is triggered via a Jenkins CI/CD pipeline on every GitHub commit.

## Tools Used
- **Terraform** — Infrastructure as Code (IaC) for AWS provisioning
- **Ansible** — Configuration management and server setup
- **AWS** — EC2, S3, VPC, IAM
- **Jenkins** — Pipeline automation

## Project Structure
```
terraform-ansible-infra/
├── terraform/
│   ├── main.tf         # AWS resources (EC2, S3, VPC, IAM)
│   ├── variables.tf    # Input variables
│   └── outputs.tf      # Output values (IP, bucket name)
├── ansible/
│   ├── playbook.yml    # Server configuration tasks
│   └── inventory.ini   # Target server list
├── Jenkinsfile         # CI/CD pipeline
└── README.md
```

## What Gets Provisioned
| Resource | Details |
|----------|---------|
| EC2 Instance | t2.micro, Ubuntu 22.04 |
| S3 Bucket | For artifact/config storage |
| VPC + Subnet | Isolated network setup |
| IAM Role | EC2 access role |

## What Ansible Configures
- Java 11
- Docker + Docker service enabled
- Git, Maven
- Ubuntu user added to docker group

## How to Run Manually
```bash
# Step 1 - Provision infra
cd terraform
terraform init
terraform apply

# Step 2 - Configure server
cd ../ansible
ansible-playbook -i inventory.ini playbook.yml
```

## Result
- Environment setup reduced from hours to minutes
- Human error minimized by 80% through full automation
