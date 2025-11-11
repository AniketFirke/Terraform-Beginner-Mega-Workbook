
# 🧰 Prerequisites (Once for All Labs)


---

## ✅ 1. AWS Account Setup

You need:

* An **AWS account**
* An **IAM user** with `AdministratorAccess` *(learning only — not for production)*

---

## ✅ 2. Install CLI Tools

### 📦 Terraform (v1.4 or later)

```bash
terraform -version
```

### 📦 AWS CLI v2

```bash
aws --version
```

---

## ✅ 3. Configure AWS Credentials

Run:

```bash
aws configure
```

Enter:

* **AWS Access Key ID**
* **AWS Secret Access Key**
* **Default region** → `ap-south-1`
* **Output format** → `json`

---

## ✅ 4. Create a Workspace for All Terraform Labs

```bash
mkdir terraform-labs
cd terraform-labs
```

Inside this directory, you will create separate folders for each project:

```
project-vpc/
project-s3-cf/
project-ec2-alb/
project-jenkins/
project-eks/
```

---

## ✅ 5. Helpful Terraform Commands (Used in Every Project)

### Initialize the project

```bash
terraform init
```

### Format Terraform files

```bash
terraform fmt
```

### Validate syntax

```bash
terraform validate
```

### Preview changes

```bash
terraform plan
```

### Create/update infrastructure

```bash
terraform apply
```

### Destroy infrastructure

```bash
terraform destroy
```

---

### 💡 Tip

Use **separate directories** for each project so:

```
terraform destroy
```

only removes resources from that specific project.

---

