# AWS Terraform Web Server Deployment

## Overview

This project automates the deployment of **two Ubuntu EC2 instances** on AWS using **Terraform**. Each instance installs Apache automatically using **User Data** and hosts a unique custom webpage.

## Features

- Provision 2 Ubuntu EC2 instances
- Install Apache Web Server automatically
- Deploy custom webpages using User Data
- Configure Security Group (SSH & HTTP)
- Use Terraform variables for configuration

## Project Structure

```text
.
├── main.tf
├── variables.tf
├── userdata1.sh
├── userdata2.sh
└── README.md
```

## Prerequisites

- AWS Account
- AWS CLI configured
- Terraform installed
- AWS Key Pair

## Deployment Steps

### 1. Clone the Repository

```bash
git clone https://github.com/<your-username>/terraform-web-server.git
cd terraform-web-server
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Validate Configuration

```bash
terraform validate
```

### 4. Review the Execution Plan

```bash
terraform plan
```

### 5. Deploy the Infrastructure

```bash
terraform apply
```

Type `yes` when prompted.

### 6. Access the Web Servers

After deployment, copy the Public IP of each EC2 instance and open it in your browser.

```
http://<EC2-Public-IP>
```

## Destroy Resources

```bash
terraform destroy
```

## Technologies Used

- Terraform
- AWS EC2
- Ubuntu
- Apache2
- Bash (User Data)

## Author

**Gautam Saini**