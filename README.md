# Strapi Deployment on AWS EC2 Using Terraform

A simple demo that deploys a **ready-to-use Strapi CMS** on **AWS EC2** using **Terraform**.  
All Strapi installation and build steps are already baked into a **custom AMI**, so reviewers only need to run Terraform to launch a working Strapi instance.

> **Important:** This repository uses my pre-built AMI. You do **not** need to create an AMI yourself.

---

## What this Project Does

This Terraform configuration:

- Creates a **security group** allowing:
  - **1337/tcp** → Strapi Admin Panel
  - **22/tcp** → SSH (optional)
- Launches an **EC2 instance** using my pre-configured Strapi AMI
- Ensures Strapi auto-starts on boot via **systemd**
- Outputs the public **Strapi admin URL** for easy access

There is **no need to install Node, Strapi, npm, or build anything** — everything is included in the AMI.

---

## Requirements

Make sure you have the following installed and configured locally:

- [Terraform](https://www.terraform.io/downloads)
- [AWS CLI](https://aws.amazon.com/cli/) (optional, for manual checks)
- An AWS account with permissions to create EC2 instances, security groups, and AMIs (if you plan to change anything)
- A key-pair in the same AWS region (used to SSH, referenced by `key_name` in `main.tf`)

---

## How to run

1. **Clone the repository**

   ```bash
   git clone <your-repo-url>
   cd <project-folder>
   ```

2. **Initialize Terraform**

   ```bash
   terraform init
   ```

3. **(Optional) Review the plan**

   ```bash
   terraform plan
   ```

4. **Apply to create resources**

   ```bash
   terraform apply -auto-approve
   ```

5. **Find the Strapi admin URL**
   After apply completes, Terraform prints an output similar to:
   ```
   strapi_url = http://<EC2_PUBLIC_IP>:1337/admin
   ```
   Open that URL in your browser and create the first admin user.

---

## 🔒 Security Group

The Terraform config creates a security group with the following inbound rules:

- **SSH (22)**
- **Custom TCP (1337)** — 0.0.0.0/0 (public) so the Admin panel can be accessed

---

## What is in the AMI

The provided AMI contains:

- Ubuntu 24.04 LTS
- Node.js v20 (required for Strapi v5)
- A fully created Strapi project (dependencies installed)
- Admin panel built (`npm run build`)
- A `systemd` service configured to start Strapi on boot (so the instance comes up ready)
