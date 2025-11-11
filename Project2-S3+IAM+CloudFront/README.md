# Project 2: S3 + IAM + CloudFront (Static Website) — README

## 📌 Overview

This project creates a **static website hosting setup** using:

* **Amazon S3** → stores the website files
* **Bucket Policy** → allows public read (beginner friendly)
* **CloudFront CDN** → accelerates global delivery
* **Terraform** → infrastructure as code

This is a beginner‑level project designed to help you learn:

* How S3 works as a website host
* How CloudFront fetches content from S3
* How Terraform resources are structured
* Basic AWS concepts (bucket, ACLs, objects, distributions)

---

## ✅ Architecture Diagram (Conceptual)

```
User → CloudFront Distribution → S3 Bucket (index.html)
```

CloudFront caches content and forwards requests to S3.

---

## 📁 Project Structure

```
Project2-S3+IAM+CloudFront/
 ├─ versions.tf
 ├─ provider.tf
 ├─ variables.tf
 ├─ main.tf
 ├─ outputs.tf
 └─ site/
     └─ index.html
```

---

## ✅ Prerequisites

Before running this project:

* Terraform installed (`terraform -version`)
* AWS CLI configured (`aws configure`)
* A unique S3 bucket name (must be globally unique)

---

## ⚙️ How This Project Works

### 1. **S3 Bucket Creation**

Terraform creates an S3 bucket to store your website files.

```
aws_s3_bucket.site
```

### 2. **Public Access Configuration** (for learning only)

To keep it simple, we:

* allow public read on objects
* disable the Block Public Access settings
* apply a public-read ACL

### 3. **Upload Website File**

`index.html` from the `site/` folder is automatically uploaded using `aws_s3_object`.

### 4. **CloudFront Distribution**

CloudFront fetches content from the S3 bucket and serves it globally with caching.

```
aws_cloudfront_distribution.cdn
```

CloudFront → S3 origin is public in this beginner version.

### 5. **Outputs**

You get:

* S3 bucket domain
* CloudFront domain (main domain to open website)

---

## 🚀 How to Deploy

### Step 1 — Go to project folder

```bash
cd project-s3-cf
```

### Step 2 — Create variables

Create a file:

```bash
nano terraform.tfvars
```

Add:

```hcl
bucket_name = "your-unique-bucket-name"
```

### Step 3 — Initialize Terraform

```bash
terraform init
```

### Step 4 — Format & Validate

```bash
terraform fmt
terraform validate
```

### Step 5 — Plan

```bash
terraform plan
```

### Step 6 — Apply

```bash
terraform apply
```

(Enter **yes** when asked)

### Step 7 — Open Your Website

Copy the CloudFront domain from Terraform output, for example:

```
d123abc4def5.cloudfront.net
```

Open in browser → Your static site is live! 🎉

---

## 🧼 Clean‑up (Avoid Charges)

Run:

```bash
terraform destroy
```

This removes:

* CloudFront distribution
* S3 bucket
* Uploaded objects

CloudFront deletion may take **5–10 mins** because AWS disables the distribution first.

---

## ✅ Key Terraform Concepts Learned

* **Resource dependencies** (Terraform handles them automatically)
* **S3 object uploads via Terraform**
* **CloudFront behavior + origins**
* **Bucket policies + ACLs**
* **Outputs for user-friendly results**

---

## ⭐ Next Level (Optional Improvements)

For production use:

* Make the S3 bucket **private**
* Use **Origin Access Control (OAC)** for secure CloudFront access
* Add **ACM certificate** for custom domain + HTTPS
* Add **cache behaviors**, TTL, logging
