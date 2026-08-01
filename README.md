# 🚀 Azure Landing Zone with Terraform

> Enterprise-grade Azure Landing Zone built using Terraform following Infrastructure as Code (IaC), reusable modules, and DevOps best practices.

![Terraform](https://img.shields.io/badge/Terraform-IaC-623CE4?style=for-the-badge&logo=terraform)
![Azure](https://img.shields.io/badge/Microsoft-Azure-0078D4?style=for-the-badge&logo=microsoftazure)
![GitHub](https://img.shields.io/badge/GitHub-Actions-181717?style=for-the-badge&logo=github)
![Linux](https://img.shields.io/badge/Linux-Ubuntu-FCC624?style=for-the-badge&logo=linux)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

---

# 📖 Project Overview

This project demonstrates how to provision and manage an enterprise-ready Azure Landing Zone using Terraform.

The infrastructure follows Infrastructure as Code (IaC) principles with reusable Parent and Child Modules to provision Azure resources in a scalable, secure, and modular way.

The repository is designed following industry best practices used in real-world DevOps projects.

---

# 🎯 Objectives

- Build Azure Landing Zone using Terraform
- Follow Infrastructure as Code (IaC)
- Modular Terraform Design
- Parent & Child Module Architecture
- Reusable Infrastructure
- Remote Backend for State Management
- Production Ready Folder Structure
- Security Best Practices
- Git & GitHub Workflow
- CI/CD Ready Repository

---

# 🏗 Architecture

Azure Landing Zone includes:

- Resource Group
- Virtual Network (VNet)
- Subnets
- Network Security Group (NSG)
- NSG Association
- Public IP
- Network Interface
- Virtual Machine
- Azure Bastion
- Azure Load Balancer
- Azure Application Gateway
- Storage Account
- Remote Backend
- Outputs
- Variables

---

# 📂 Repository Structure

```text
azure-landing-zone-terraform/

│
├── environment/
│   └── preprod/
│       ├── backend.tf
│       ├── provider.tf
│       ├── main.tf
│       ├── variables.tf
│       ├── terraform.tfvars
│       └── outputs.tf
│
├── modules/
│   ├── resource_group/
│   ├── virtual_network/
│   ├── subnet/
│   ├── nsg/
│   ├── nsg_association/
│   ├── public_ip/
│   ├── nic/
│   ├── vm/
│   ├── bastion/
│   ├── load_balancer/
│   ├── app_gateway/
│   ├── storage_account/
│   └── keyvault/
│
├── .gitignore
├── README.md
└── LICENSE
```

---

# ⚙ Technologies Used

- Terraform
- Microsoft Azure
- Azure CLI
- Git
- GitHub
- PowerShell
- Linux
- VS Code

---

# 🧰 Terraform Concepts Used

- Provider
- Resource
- Variables
- Outputs
- Local Values
- Data Sources
- Parent Module
- Child Module
- for_each
- count
- Dynamic Block
- Conditional Expressions
- Functions
- Lifecycle
- Remote Backend
- State Locking
- Null Resource
- Provisioners

---

# 🔐 Security Best Practices

- Remote State Storage
- State Locking
- .gitignore
- Principle of Least Privilege
- Modular Design
- No Hardcoded Credentials
- Reusable Infrastructure

---

# 🚀 Deployment Steps

## Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/azure-landing-zone-terraform.git
```

---

## Initialize Terraform

```bash
terraform init
```

---

## Validate Configuration

```bash
terraform validate
```

---

## Format Code

```bash
terraform fmt
```

---

## Generate Execution Plan

```bash
terraform plan
```

---

## Deploy Infrastructure

```bash
terraform apply
```

---

## Destroy Infrastructure

```bash
terraform destroy
```

---

# 🌿 Git Workflow

```text
main
 │
 ├── feature/resource-group
 ├── feature/network
 ├── feature/nsg
 ├── feature/vm
 ├── feature/keyvault
 ├── feature/appgateway
 │
 ▼
 Pull Request
 │
 ▼
 Code Review
 │
 ▼
 Merge
 │
 ▼
 Main Branch
```

---

# 📌 Future Enhancements

- Azure Firewall
- Azure Key Vault
- Azure Kubernetes Service (AKS)
- Azure Monitor
- Azure Backup
- Private Endpoint
- Azure Policy
- Azure Firewall Policy
- WAF
- Log Analytics
- Diagnostic Settings

---

# 📈 CI/CD Roadmap

Future implementation will include:

- GitHub Actions
- Terraform fmt
- Terraform Validate
- TFLint
- tfsec
- Checkov
- Gitleaks
- Trivy
- Infracost
- Terraform Plan
- Manual Approval
- Terraform Apply

---

# 👨‍💻 Author

**Satyam Rai**

DevOps | Cloud | Terraform | Azure

📧 Email:
satyam636rai@gmail.com

🔗 LinkedIn:
https://linkedin.com/in/satyam636

🔗 GitHub:
https://github.com/satyamrai-automation

---

# ⭐ Support

If you found this project useful, consider giving it a ⭐ on GitHub.

It motivates me to build more real-world DevOps projects.

---

# 📜 License

This project is licensed under the MIT License.

