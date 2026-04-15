# Variables let you change values in one place
variable "cluster_name" {
  description = "Name for your EKS cluster"
  default     = "my-devops-cluster"
}

variable "region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "ecr_image_uri" {
  description = "Your ECR image URI from Phase 2"
  # Example: 123456789.dkr.ecr.us-east-1.amazonaws.com/my-devops-app:latest
  default     = "406159385314.dkr.ecr.us-east-1.amazonaws.com/my-devops-app:latest"
}