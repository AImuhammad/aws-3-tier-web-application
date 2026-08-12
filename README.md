# AWS 3-Tier Web Application

A highly available 3-tier web application deployed on AWS using Terraform.

## Architecture

The application uses:

- Application Load Balancer (ALB)
- Two EC2 application servers across two Availability Zones
- Nginx reverse proxy
- Python Flask application
- Amazon RDS MySQL
- AWS Secrets Manager
- Amazon VPC
- Public and private subnets
- Internet Gateway
- NAT Gateway
- IAM roles and policies
- AWS Systems Manager Session Manager

## Architecture Flow

Internet
   |
   v
Application Load Balancer
   |
   +-------------------+
   |                   |
   v                   v
AZ1 EC2             AZ2 EC2
Nginx               Nginx
Flask               Flask
   |                   |
   +---------+---------+
             |
             v
          RDS MySQL
             |
             v
      AWS Secrets Manager

## AWS Infrastructure

### VPC

- Custom VPC
- Public subnets in two Availability Zones
- Private application subnets in two Availability Zones
- Private database subnets in two Availability Zones
- Internet Gateway
- NAT Gateway
- Route tables

### Application Layer

Two EC2 instances are deployed:

- AZ1 application server
- AZ2 application server

Each server runs:

- Amazon Linux 2023
- Nginx
- Python 3
- Flask
- Boto3
- PyMySQL

Nginx receives traffic on port 80 and proxies requests to Flask on port 5000.

### Database Layer

Amazon RDS MySQL is deployed in private database subnets.

The application retrieves database credentials from AWS Secrets Manager.

### Security

Separate security groups are used for:

- Application Load Balancer
- Application servers
- RDS

The application servers are located in private subnets.

AWS Systems Manager Session Manager is used for administrative access.

## Terraform

Terraform provisions the AWS infrastructure including:

- VPC
- Subnets
- Route tables
- Internet Gateway
- NAT Gateway
- Security groups
- EC2
- IAM
- Application Load Balancer
- Target group
- RDS
- Secrets Manager

## Validation

The application was tested through the Application Load Balancer using 20 requests.

AZ1 successfully returned:

Application Server: AZ1
RDS Connection: SUCCESS
Secrets Manager: SUCCESS

AZ2 successfully returned:

Application Server: AZ2
RDS Connection: SUCCESS
Secrets Manager: SUCCESS

Both EC2 instances were confirmed healthy in the ALB target group.

## Technologies

- AWS
- Terraform
- EC2
- VPC
- ALB
- RDS MySQL
- Secrets Manager
- IAM
- Systems Manager
- Nginx
- Python
- Flask
- Linux

## Project Status

**Completed**

The infrastructure has been successfully deployed, tested, and validated across two Availability Zones.
