# AWS Region
variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

# VPC CIDR Block
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

# Public Subnet CIDR Block
variable "public_subnet_cidr" {
  description = "CIDR block for public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

# Availability Zone
variable "availability_zone" {
  description = "Availability zone for subnet"
  type        = string
  default     = "us-east-1a"
}

# EC2 Instance Type
variable "instance_type" {
  description = "EC2 instance type (must be free-tier eligible)"
  type        = string
  default     = "t3.micro"
}

# SSH Key Pair Name (optional - leave empty if not using key pair)
variable "key_name" {
  description = "Name of AWS key pair for SSH access (optional)"
  type        = string
  default     = ""
}
