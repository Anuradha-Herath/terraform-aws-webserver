# Configure the AWS Provider
terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure AWS Provider
# Note: AWS credentials should be configured via:
# - AWS CLI: aws configure
# - Environment variables: AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY
# - IAM roles (if running on EC2)
provider "aws" {
  region = var.aws_region
}
