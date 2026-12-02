# Terraform configuration block
terraform {
  # Specifies the required providers
  required_providers {
    aws = {
      source  = "hashicorp/aws" # Provider source
      version = "6.70.0"       # Provider version
    }
  }
}

# AWS provider configuration block
provider "aws" {
  region = "us-east-1"
}