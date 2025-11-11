# Project 3 — EC2 + Application Load Balancer (Beginner Level)

This project creates **two EC2 web servers** behind an **AWS Application Load Balancer (ALB)** using Terraform. It is designed for beginners to understand networking, EC2 provisioning, security groups, and load balancing.

---

## ✅ Project Overview

### You will build:

* A Load Balancer (ALB)
* Two EC2 instances (web-1, web-2)
* A Target Group
* Security Groups for ALB and EC2
* User data to auto-install Apache web server

### You need:

* **VPC ID**
* **Two Public Subnet IDs**

You get these from **Project 1 (VPC)**.

---

## 📁 Folder Structure

```
project-ec2-alb/
 ├─ versions.tf
 ├─ provider.tf
 ├─ variables.tf
 ├─ data-ami.tf
 ├─ main.tf
 └─ outputs.tf
```

---

## ✅ Step-by-Step Instructions

### ### 1️⃣ Create `terraform.tfvars`

Create a file with your VPC & subnet values:

```hcl
vpc_id = "<your-vpc-id>"
public_subnet_ids = ["<public-subnet-1>", "<public-subnet-2>"]
```

---

## 2️⃣ Initialize Terraform

```bash
terraform init
```

Downloads AWS provider and sets up the working directory.

---

## 3️⃣ Format & Validate Code

```bash
terraform fmt
terraform validate
```

Ensures your code is clean and error-free.

---

## 4️⃣ Preview Changes

```bash
terraform plan
```

Shows what resources will be created.

---

## 5️⃣ Deploy Infrastructure

```bash
terraform apply
```

Approve with **yes**.

Once deployed, Terraform prints:

* ✅ ALB DNS URL → open in browser

Refresh page and you’ll see responses from both EC2 instances.

---

## ✅ Important Concepts

### **1. Security Groups**

* **ALB SG** → Allows 80 from anywhere
* **EC2 SG** → Allows 80 only from ALB SG

This is best practice (zero trust).

### **2. User Data Script**

Automatically installs Apache on EC2:

```bash
#!/bin/bash
dnf install -y httpd
systemctl enable --now httpd
echo "<h1>Hello from $(hostname)</h1>" > /var/www/html/index.html
```

### **3. Target Group + Health Checks**

ALB forwards traffic to EC2 and checks health via `/`.

---

## ✅ Files Explained

### **versions.tf**

Specifies Terraform and AWS provider versions.

### **provider.tf**

Defines AWS provider and region.

### **variables.tf**

Holds VPC ID, subnet IDs, and region.

### **data-ami.tf**

Fetches the latest Amazon Linux AMI from SSM.

### **main.tf**

Creates:

* Security Groups
* EC2 instances (2)
* ALB
* Target Group
* Listener

### **outputs.tf**

Shows ALB DNS name after creation.

---

## ✅ Testing Your Setup

* Open ALB DNS from outputs
* Refresh several times
* You should see:

  * "Hello from web-0"
  * "Hello from web-1"

---

## ✅ Clean Up (VERY IMPORTANT)

```bash
'terraform destroy'
```

Type **yes**.

This deletes:

* 2 EC2 instances
* ALB
* Target Group
* Security Groups

Avoids unwanted AWS charges.

---

