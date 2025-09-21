# Terraform Lab3 Project

## Project Overview
This project provisions a multi-tier AWS infrastructure using Terraform. It demonstrates VPC, public/private subnets, EC2 instances, load balancers, security groups, and remote state management with S3 state locking.

### Automation Features
- Uses `local-exec` provisioner to print the public and private IP addresses of each EC2 instance after creation.
- Uses `remote-exec` provisioner to automatically install Nginx on all public EC2 machines.

---

## 1. Network Architecture Diagram
![alt text](ScreenShoots/image.png)

---

## 2. Proxy Configuration in Public EC2
The public EC2 instance is configured as a proxy to forward traffic to the private load balancer.

![alt text](ScreenShoots/image-4.png)

---

## 3. Public DNS of Public LB Forwarding to Private EC2
Demonstrates how the public load balancer's DNS forwards traffic to the private EC2 instance.

![alt text](ScreenShoots/image-1.png)
![alt text](ScreenShoots/image-2.png)

---

## 4. Terraform State Locking with S3
This project uses an S3 bucket for remote state storage and state locking. When one user is applying changes, others are prevented from making concurrent changes, ensuring state consistency.

![alt text](ScreenShoots/image-3.png)
![alt text](ScreenShoots/image-5.png)

---

## 5. How to Use
1. Clone this repository.
2. Configure your AWS credentials in one of the following ways:
   - Add your credentials to the `creds` file
   - Or export them as environment variables:
     ```bash
     export AWS_ACCESS_KEY_ID=YOUR_KEY
     export AWS_SECRET_ACCESS_KEY=YOUR_SECRET
     export AWS_DEFAULT_REGION=us-east-1
     ```
3. Create an S3 bucket for remote state and state locking (if not already created):
   ```bash
   aws s3api create-bucket --bucket <your-unique-bucket-name> --region us-east-1
   ```
   Ensure your backend configuration in Terraform matches the bucket name and region.
3. Initialize Terraform:
   ```bash
   terraform init
   ```
4. Plan the deployment:
   ```bash
   terraform plan
   ```
5. Apply the deployment:
   ```bash
   terraform apply
   ```

---

## 6. Requirements
- Terraform >= 1.5.0 (required for `use_lockfile` support)
- AWS account and credentials

---

## 7. Authors / Credits
- Mohamed Saeed

---
