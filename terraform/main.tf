# Tell Terraform which version to use and where to store state
terraform {
  required_version = ">= 1.7"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Store state safely in S3 — change YOUR_NAME to match above
  backend "s3" {
    bucket = "devops-tf-state-jim"
    key    = "eks/terraform.tfstate"
    region = "us-east-1"
  }
}

# Tell Terraform to use AWS in us-east-1
provider "aws" {
  region = "us-east-1"
}