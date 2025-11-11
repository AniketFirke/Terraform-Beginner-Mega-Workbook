# Jenkins on AWS EC2 using Terraform

This project provisions a fully working **Jenkins server on AWS EC2** using Terraform. It creates:

* EC2 instance (Amazon Linux 2023)
* Security Group allowing Jenkins (8080) + SSH (22)
* Jenkins installation via `user_data`
* Outputs the Jenkins URL

---

## ✅ Project Structure

```
project-jenkins/
 ├─ versions.tf
 ├─ provider.tf
 ├─ variables.tf
 ├─ data-ami.tf
 ├─ main.tf
 ├─ outputs.tf
 └─ terraform.tfvars (created by you)
```

---

## ✅ Prerequisites

* AWS Account
* AWS CLI configured:

  ```bash
  aws configure
  ```
* Terraform installed:

  ```bash
  terraform -version
  ```
* You should have a VPC + public subnet (from Project 1)

---

## ✅ What This Project Does

1. Fetches latest Amazon Linux 2023 AMI using SSM
2. Creates a security group:

   * Port 8080 (Jenkins UI)
   * Port 22 (SSH)
3. Launches EC2 instance with Jenkins pre-installed
4. Outputs Jenkins URL

---

## ✅ How to Configure Before Running

Create a file `terraform.tfvars`:

```hcl
vpc_id           = "vpc-xxxxxxxx"
public_subnet_id = "subnet-xxxxxxxx"
my_ip_cidr       = "YOUR.IP.ADDRESS/32"
```

> Use `0.0.0.0/0` only if you are testing and do not care about security.

---

## ✅ Commands to Run the Project

### 1️⃣ Initialize Terraform

```bash
terraform init
```

### 2️⃣ Format and Validate

```bash
tf fmt
tf validate
```

### 3️⃣ Preview Changes

```bash
terraform plan
```

### 4️⃣ Apply (Create Jenkins Server)

```bash
terraform apply
```

Type **yes** when asked.

After apply completes, you will see:

```
jenkins_url = "http://<PUBLIC-IP>:8080"
```

Open this in your browser.

---

## ✅ Get Jenkins Initial Admin Password

SSH into your instance:

```bash
ssh ec2-user@<public-ip>
```

Then get the password:

```bash
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
```

Copy it into the Jenkins setup wizard.

---

## ✅ How the Installation Works (user_data)

`user_data` runs on EC2 startup:

* Installs Java 21
* Installs Jenkins repo
* Installs Jenkins
* Starts Jenkins service

This ensures Jenkins is ready on first boot.

---

## ✅ Cleanup (Avoid AWS Charges)

```bash
terraform destroy
```

Type **yes** to confirm.

---

## ✅ Troubleshooting

### Jenkins UI not opening?

* Security group missing port 8080
* Check instance public IP
* Ensure Jenkins service is running:

  ```bash
  sudo systemctl status jenkins
  ```

### SSH not working?

* Use correct key pair
* Port 22 allowed only to your IP

---



## ✅ Summary

You now have a fully automated Jenkins setup using Terraform:
✅ EC2 provisioning
✅ Jenkins installation
✅ Secure access
✅ Reproducible infrastructure

