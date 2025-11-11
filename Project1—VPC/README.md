# ✅ Project 1 — AWS VPC (Beginner Level) 

This project builds a **simple AWS Virtual Private Cloud (VPC)** with the following components using **Terraform**:

✅ 1 VPC (10.0.0.0/16)
✅ 2 Public Subnets (2 Availability Zones)
✅ Internet Gateway
✅ Public Route Table + Route to IGW
✅ Route Table Associations

This is the **base networking setup** used by later Terraform projects.

---

# 📁 Project Structure

```
project-vpc/
 ├── versions.tf
 ├── provider.tf
 ├── variables.tf
 ├── main.tf
 └── outputs.tf
```

---

# 🧰 Prerequisites

Before starting, install and configure:

### ✅ Terraform

Check version:

```bash
terraform -version
```

### ✅ AWS CLI

```bash
aws --version
```

### ✅ Configure AWS credentials

```bash
aws configure
# Enter Access Key, Secret Key, Region (ap-south-1), output json
```

---

# 🚀 Project Requirements

### You will create:

* A VPC
* 2 Public Subnets (spread across AZs)
* Internet Gateway
* Public Route Table
* Route 0.0.0.0/0 to IGW
* Associate subnets with public route table

This forms the **foundation** for any AWS infrastructure.

---



# ▶️ Running the Project

```bash
cd project-vpc
```

### ✅ Initialize project

```bash
terraform init
```

### ✅ Format files

```bash
terraform fmt
```

### ✅ Validate configuration

```bash
terraform validate
```

### ✅ Preview changes

```bash
terraform plan
```

```bash
terraform apply
```

### ✅ Apply changes (create infrastructure)

```bash
terraform apply
```

Type **yes** when asked.

✅ Output will show:

* VPC ID
* Subnet IDs

These outputs will be used in the next projects (EC2, ALB, Jenkins, EKS).
VPC, IGW, 2 public subnets, public route table. Save the outputs; you’ll reuse subnet IDs later.
---

# 🧽 Clean Up (to avoid AWS bills)

```bash
terraform destroy
```


