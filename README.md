# Terraform EC2 Strapi Deployment 🚀

## 📌 Project Overview
This project demonstrates how to provision an **AWS EC2 Ubuntu instance** using **Terraform (Infrastructure as Code)** and automatically deploy a **Strapi CMS application** using a **user-data bootstrap script**.

It follows a **module-based architecture** to keep infrastructure clean, reusable, and scalable.

This repository is ideal for **beginners and intermediate learners** who want hands-on experience with:

- AWS Cloud
- Terraform Infrastructure as Code
- Automated Application Deployment
- DevOps fundamentals

---

## 🎯 Objectives

- Understand **Infrastructure as Code (IaC)**
- Learn **Terraform fundamentals**
- Automate **EC2 provisioning**
- Deploy an application automatically with **user-data**
- Practice **modular Terraform structure**
- Gain experience with **AWS networking & security**
- Learn **resource lifecycle management** (apply & destroy)

---

## ✨ Features

- Modular Terraform architecture
- Automated EC2 instance creation
- Ubuntu server configuration
- Security Group setup (SSH + Strapi port 1337)
- Internet Gateway & Public IP assignment
- User-data script for automatic Strapi installation
- Output variables for public IP and application URL
- Easy cleanup using `terraform destroy`
- SSH Key Pair automation

---

## 🧱 Architecture

The infrastructure created includes:

- **AWS EC2 Instance (Ubuntu 22.04)**
- **Security Group**
  - Port **22** → SSH Access
  - Port **1337** → Strapi Application
- **Internet Gateway** for public access
- **Terraform Modules** for reusability
- **User-Data Script** to install:
  - Node.js
  - npm
  - Git
  - Strapi CMS

---

## 📁 Project Structure

terraform-ec2-strapi-main/
│
├── keys/
│ ├── terraform-strapi-key
│ └── terraform-strapi-key.pub
│
├── modules/
│ └── ec2/
│ ├── main.tf
│ ├── variables.tf
│ └── outputs.tf
│
├── user_data/
│ └── install_strapi.sh
│
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
└── README.md

yaml
Copy code

---

## ⚙️ Prerequisites

Before running this project, ensure you have:

- **AWS Account**
- **Terraform Installed**
- **AWS CLI Installed**
- **Git Installed**
- **SSH Installed**

Configure AWS credentials:

```bash
aws configure
🚀 How to Run
1. Clone Repository
bash
Copy code
git clone <repo-url>
cd terraform-ec2-strapi-main
2. Initialize Terraform
bash
Copy code
terraform init
3. Create SSH Key
bash
Copy code
mkdir keys
ssh-keygen -t rsa -b 4096 -f keys/terraform-strapi-key
Press Enter twice for no passphrase.

4. Plan Infrastructure
bash
Copy code
terraform plan
Enter key name when prompted:

vbnet
Copy code
terraform-strapi-key
5. Apply Infrastructure
bash
Copy code
terraform apply
Type:

bash
Copy code
yes
6. Access Strapi
After deployment completes, Terraform outputs:

ini
Copy code
strapi_url = http://<public-ip>:1337
Open it in your browser after 2–5 minutes.

🧹 Destroy Infrastructure
To avoid AWS charges:

bash
Copy code
terraform destroy
Type:

bash
Copy code
yes
🔁 Terraform Lifecycle Used
Command	Purpose
terraform init	Initialize providers
terraform plan	Preview changes
terraform apply	Create infrastructure
terraform destroy	Remove infrastructure

⚠️ Common Errors & Fixes
Error 1 — SSH Public Key Not Found
Error Message

sql
Copy code
Invalid function argument
Invalid value for "path" parameter: no file exists at "./keys/terraform-strapi-key.pub"
Cause

Terraform could not find the SSH public key file.

Fix

Create the keys folder and generate SSH keys:

bash
Copy code
mkdir keys
ssh-keygen -t rsa -b 4096 -f keys/terraform-strapi-key
Error 2 — Wrong Input at Apply Confirmation
Problem

User typed key name instead of yes.

Fix

Two different prompts exist:

Prompt	What to Enter
var.key_name	terraform-strapi-key
Do you want to perform these actions?	yes

Error 3 — Strapi Not Opening Immediately
Cause

User-data script still installing packages.

Fix

Wait 3–5 minutes and refresh browser.

Error 4 — Port Not Accessible
Cause

Security Group missing port 1337.

Fix

Ensure Security Group allows:

TCP Port 1337

Source 0.0.0.0/0

📈 Learning Outcomes
After completing this project, you will understand:

Terraform resource management

AWS EC2 automation

Infrastructure modularization

Cloud networking basics

DevOps deployment automation

SSH key management

Cost control using destroy

🔐 Security Notes
Never upload private keys to GitHub

Use .gitignore for keys/

Destroy unused infrastructure

Restrict security group rules in production

💡 Future Improvements
Add RDS Database

Add Load Balancer

Use Docker

CI/CD Pipeline

Domain + HTTPS

Auto-Scaling Group

🏁 Conclusion
This project provides a real-world DevOps workflow:

Provision → Configure → Deploy → Access → Destroy

It builds strong foundations in Terraform + AWS + Automation, preparing you for real cloud engineering tasks.

Happy Learning & Deploying! 
