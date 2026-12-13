# AWS Infrastructure with Terraform and Terragrunt

## Overview

This project demonstrates how to provision and manage AWS infrastructure using **Terraform** and **Terragrunt**.

The infrastructure is designed to host a simple Nginx web server on an EC2 instance inside a custom AWS VPC. Terragrunt is used to manage reusable Terraform modules and remote state configuration.

## Architecture

The project provisions the following AWS resources:

- **VPC** – Custom virtual private cloud (`10.0.0.0/16`).
- **Public subnet** – Hosts the EC2 instance.
- **Internet Gateway** – Provides internet connectivity.
- **Route table** – Routes outbound internet traffic.
- **Security Group** – Allows HTTP traffic and restricted SSH access.
- **EC2 instance** – Runs Amazon Linux 2023 with Nginx installed.

Terraform state is stored remotely in an S3 bucket with versioning and encryption enabled. S3 native state locking is used to prevent concurrent state modifications.

![AWS Infrastructure Architecture](images/architecture.png)

## Technologies

- AWS
- Terraform
- Terragrunt
- Amazon S3
- Amazon EC2
- AWS CLI
- Git and GitHub

## Project Structure

```text
aws-terragrunt-project/
├── root.hcl
├── environments/
│   └── dev/
│       ├── networking/
│       │   └── terragrunt.hcl
│       └── ec2/
│           └── terragrunt.hcl
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── ec2/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── README.md
```

## Key Features

- Reusable Terraform modules for networking and compute resources.
- Centralized Terragrunt configuration.
- Remote state management using Amazon S3.
- S3 state versioning and server-side encryption.
- Native S3 state locking.
- Restricted SSH access using an environment variable.
- Automatic Nginx installation using EC2 user data.

## Prerequisites

Before deploying the infrastructure, make sure you have:

- An AWS account.
- AWS CLI installed and configured with an AWS SSO profile.
- Terraform installed.
- Terragrunt installed.
- An S3 bucket created for remote Terraform state.

## Deployment

Authenticate with AWS SSO:

```bash
aws sso login --profile cv-project
```

Set the allowed SSH IP address:

```bash
export SSH_ALLOWED_CIDR="$(curl -4 -s https://checkip.amazonaws.com)/32"
```

Initialize and deploy the networking module:

```bash
cd environments/dev/networking

AWS_PROFILE=cv-project terragrunt init
AWS_PROFILE=cv-project terragrunt apply
```

Deploy the EC2 module:

```bash
cd ../ec2

AWS_PROFILE=cv-project terragrunt init
AWS_PROFILE=cv-project terragrunt apply
```

After deployment, the EC2 public IP address is available through the Terraform outputs. Open the IP address in a browser to access the Nginx welcome page.

## Destroy Infrastructure

To avoid unnecessary AWS charges, destroy the resources when they are no longer needed.

First destroy the EC2 resources:

```bash
cd environments/dev/ec2

AWS_PROFILE=cv-project terragrunt destroy
```

Then destroy the networking resources:

```bash
cd ../networking

AWS_PROFILE=cv-project terragrunt destroy
```

The S3 bucket containing the Terraform state is managed separately and is not destroyed by these commands.

## Security Considerations

- AWS credentials are managed through AWS SSO.
- SSH access is restricted to a specified public IP address.
- The S3 bucket has public access blocked.
- S3 server-side encryption and versioning are enabled.
- Sensitive local configuration files and Terraform state files are excluded from Git.

## Author

**GitHub:** [schuschii](https://github.com/schuschii)