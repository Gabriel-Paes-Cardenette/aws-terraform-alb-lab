# AWS Terraform ALB Lab

![Terraform](https://img.shields.io/badge/Terraform-v1.x-623CE4?logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-Application_Load_Balancer-FF9900?logo=amazonaws&logoColor=white)
![Infrastructure as Code](https://img.shields.io/badge/Infrastructure_as_Code-IaC-blue)

Provisioning a highly available AWS web infrastructure using Terraform with an Application Load Balancer distributing traffic across multiple EC2 instances.

---

# 🎯 Objective

This project demonstrates how to build a highly available web architecture on AWS using Terraform.

The infrastructure includes:

- Amazon VPC
- Public Subnets
- Internet Gateway
- Route Table
- Security Groups
- Two EC2 Web Servers
- Application Load Balancer (ALB)
- Target Group
- Health Checks
- HTTP Listener

The entire infrastructure lifecycle was managed using Infrastructure as Code (IaC).

---

# 🏗 Architecture

```text
                     Internet
                         │
                         ▼
              Application Load Balancer
                         │
                         ▼
                  HTTP Listener :80
                         │
                         ▼
                   Target Group
                  /            \
                 ▼              ▼
         EC2 Web Server 1   EC2 Web Server 2
```

---

# ☁ AWS Services Used

- Amazon VPC
- Amazon EC2
- Application Load Balancer (ALB)
- Target Group
- Internet Gateway
- Route Table
- Security Groups
- AWS IAM
- AWS CLI

---

# 🚀 Terraform Workflow

```bash
terraform init

terraform validate

terraform plan

terraform apply

terraform destroy
```

---

# 📸 Screenshots

## Terraform Init

<p align="center">
<img src="screenshots/terraform-init.png" width="900">
</p>

---

## Terraform Validate

<p align="center">
<img src="screenshots/terraform-validate.png" width="900">
</p>

---

## Terraform Plan

<p align="center">
<img src="screenshots/terraform-plan.png" width="900">
</p>

---

## Terraform Apply

<p align="center">
<img src="screenshots/terraform-apply-success.png" width="900">
</p>

---

## EC2 Instances

<p align="center">
<img src="screenshots/aws-ec2-running.png" width="900">
</p>

---

## Application Load Balancer

<p align="center">
<img src="screenshots/aws-load-balancer.png" width="900">
</p>

---

## Target Group Health Check

<p align="center">
<img src="screenshots/aws-health-check.png" width="900">
</p>

---

## Load Balancer Validation

<p align="center">
<img src="screenshots/alb-load-balancer-validation.png" width="900">
</p>

---

## Terraform Destroy

<p align="center">
<img src="screenshots/terraform-destroy-success.png" width="900">
</p>

---

# 📚 Concepts Practiced

- Infrastructure as Code (IaC)
- Application Load Balancer
- Target Groups
- Health Checks
- HTTP Listener
- Amazon EC2
- AWS Networking
- High Availability
- Multi-AZ Architecture
- Security Groups
- Terraform Resources

---

# 🎯 Skills Demonstrated

- Terraform
- AWS
- Amazon EC2
- Application Load Balancer
- Target Groups
- Infrastructure as Code
- Cloud Networking
- High Availability
- Git
- GitHub

---

# 📂 Project Structure

```text
aws-terraform-alb-lab/
│
├── screenshots/
├── diagrams/
├── provider.tf
├── variables.tf
├── outputs.tf
├── main.tf
├── README.md
└── .gitignore
```

---

# 📖 What I Learned

During this lab I provisioned a complete AWS web infrastructure using Terraform.

The project demonstrates how an Application Load Balancer distributes HTTP traffic across multiple EC2 instances while continuously monitoring their health through a Target Group.

The complete infrastructure lifecycle was executed:

- Infrastructure Provisioning
- Validation
- Load Balancer Testing
- Infrastructure Destruction

Following Infrastructure as Code best practices.

---

# 🚀 Next Projects

- Terraform + Auto Scaling Group (ASG)
- Terraform + Amazon ECS
- Terraform + Amazon EKS
- Terraform + Amazon RDS
- Terraform + Remote State (S3 Backend)
- Terraform Modules