# 🚀 Terraform AWS Infrastructure


> Production-ready Terraform repository for provisioning and managing AWS infrastructure using Infrastructure as Code (IaC).

![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?style=for-the-badge&logo=terraform)
![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?style=for-the-badge&logo=amazonaws)
![GitHub](https://img.shields.io/badge/GitHub-Version%20Control-181717?style=for-the-badge&logo=github)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

---

> 👨‍💻 Author -Mithrugan KS (DevSecOps Engineer)

---

## 📖 Overview

This repository contains reusable Terraform modules and environment-specific configurations for provisioning AWS infrastructure.

The repository is organized to separate:

- Reusable Terraform modules
- Environment-specific deployments
- Terraform backend configuration
- Project documentation

---

## 📂 Current Repository Structure

```text
terraform-aws-infrastructure/
│
├── bootstrap/
│   ├── backend/
│   └── README.md
│
├── docs/
│   └── README.md
│
├── environments/
│   └── production/
│       └── vpc/
│
├── modules/
│   └── vpc/
│
├── .gitignore
├── LICENSE
└── README.md
```

---

## 📁 Directory Overview

| Directory | Purpose |
|----------|---------|
| **bootstrap/** | Terraform backend infrastructure (Remote State, S3 Backend). |
| **docs/** | Project documentation and architecture notes. |
| **modules/** | Reusable Terraform modules. |
| **environments/** | Environment-specific Terraform deployments. |

---

## 📦 Available Modules

| Module | Description |
|--------|-------------|
| **VPC** | Provisions a highly available AWS VPC with 2 Public Subnets, 2 Private Application Subnets, and 2 Isolated Private Database Subnets across multiple Availability Zones. Includes                           an Internet Gateway, 2 NAT Gateways (one per Availability Zone) for high availability, and dedicated Public ,Private,and private database Route Tables for secure network segmentation.

---

## 🚀 How to Use

Each Terraform module contains its own deployment guide.

Navigate to the appropriate directory and follow the corresponding README.

| Resource | Deployment Guide |
|----------|------------------|
| **Terraform Backend** | `bootstrap/backend/README.md` |
| **VPC** | `environments/production/vpc/README.md` |

---

## 🛠️ Technologies

- Terraform
- Amazon Web Services (AWS)
- Git
- GitHub

---
## 📄 License

This project is licensed under the MIT License.
