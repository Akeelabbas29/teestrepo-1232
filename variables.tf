variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "enrealm-sample"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "db_password" {
  description = "Database password for RDS instance (sensitive)"
  type        = string
  sensitive   = true
  default     = ""
}

variable "api_key" {
  description = "API key for external service integration (sensitive)"
  type        = string
  sensitive   = true
  default     = ""
}
