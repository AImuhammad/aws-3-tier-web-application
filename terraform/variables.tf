variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS CLI profile"
  type        = string
  default     = "lab"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "aws-3-tier-web-application"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
