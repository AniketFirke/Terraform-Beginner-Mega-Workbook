
# ✅ **Project 5 — Deploy Kubernetes Cluster on AWS EKS using Terraform**

This project creates a **production-style EKS cluster** using Terraform, along with a sample Kubernetes application exposed via a LoadBalancer.

Perfect for beginners who want to understand how AWS EKS works with Terraform.

---

# 📌 **Project Overview**

### ✅ What you will build

* An **EKS Cluster** (AWS-managed control plane)
* A **Managed Node Group** (EC2 worker nodes)
* A **Kubernetes Deployment + Service**
* Public LoadBalancer to access the app

### ✅ Tools used

* Terraform
* AWS CLI
* kubectl
* Community Terraform module: `terraform-aws-modules/eks/aws`

---

# 📁 **Project Structure**

```
project-eks/
 ├─ versions.tf
 ├─ provider.tf
 ├─ variables.tf
 ├─ main.tf
 ├─ outputs.tf
 └─ app/
     └─ deployment.yaml
```

---

# ✅ **Prerequisites**

### ✅ Install CLI tools

```
terraform -version
aws --version
kubectl version --client
```

### ✅ Configure AWS credentials

```
aws configure
```

Enter:

* AWS Access Key
* AWS Secret Key
* Region → `ap-south-1`
* Output → `json`

### ✅ Required: VPC from PROJECT-1

You must provide:

* `vpc_id`
* 2 public subnet IDs

---

# ✅ **How to Use This Project**

## **1️⃣ Create terraform.tfvars**

Create a `terraform.tfvars` file with your own inputs:

```hcl
vpc_id = "vpc-xxxxxx"
public_subnet_ids = ["subnet-aaa", "subnet-bbb"]
```

---

## **2️⃣ Initialize the project**

```bash
terraform init
```

---

## **3️⃣ Format & validate**

```bash
terraform fmt
terraform validate
```

---

## **4️⃣ Preview the changes**

```bash
terraform plan
```

---

## **5️⃣ Deploy the EKS Cluster**

```bash
terraform apply
```

This will create:
✅ EKS control plane
✅ Managed node group
✅ IAM roles
✅ Security groups

**Note:** EKS creation takes **10–15 minutes**.

---

# ✅ **6️⃣ Configure kubectl for the new cluster**

After apply succeeds:

```bash
aws eks update-kubeconfig \
  --name lab-eks \
  --region ap-south-1
```

Verify:

```bash
kubectl get nodes
```

You should see 1–2 worker nodes.

---

# ✅ **7️⃣ Deploy the sample application**

Inside the project folder:

```bash
kubectl apply -f app/deployment.yaml
```

Check service:

```bash
kubectl get svc hello-svc
```

Copy the **EXTERNAL-IP** and open in browser →
✅ Your app is live!

---

# ✅ **8️⃣ Clean Up**

### Delete Kubernetes app:

```bash
kubectl delete -f app/deployment.yaml
```

### Destroy EKS:

```bash
terraform destroy
```

---

# ✅ Important Concepts (Beginner Notes)

### ⭐ Terraform State

Terraform tracks resources in `terraform.tfstate`.
Don’t modify manually.

### ⭐ Modules

EKS is complex, so we use a stable community module.
This simplifies networking, IAM, node groups, autoscaling, etc.

### ⭐ IAM Roles

Terraform automatically creates:

* Cluster Role
* Node group Role
* Autoscaler permissions (optional)

### ⭐ LoadBalancer Service

The sample `Service: LoadBalancer` instructs AWS to create an ELB.

---

# ✅ Troubleshooting

### ❌ `Unauthorized` when running kubectl

Run:

```bash
aws eks update-kubeconfig --name lab-eks --region ap-south-1
```

### ❌ Nodes show NotReady

Fix:

```
kubectl get events -A
```

(Usually subnet, SG, or IAM issue.)

### ❌ ELB not working

Ensure:

* Subnets are public
* Proper route to Internet Gateway

---
