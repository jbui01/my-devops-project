# We use the official AWS EKS module — it handles all the
# complex IAM roles and networking setup automatically
module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.29"

  # Use default VPC to keep things simple for beginners
  vpc_id     = data.aws_vpc.default.id
  subnet_ids = data.aws_subnets.default.ids

  # Allow your laptop to connect to the cluster
  cluster_endpoint_public_access = true

  # The worker nodes — EC2 servers that run your containers
  eks_managed_node_groups = {
    workers = {
      instance_types = ["t3.medium"]
      min_size       = 1
      max_size       = 3
      desired_size   = 2
      ami_type       = "AL2_x86_64"
    }
  }

  # Give your own AWS user admin access to the cluster
  enable_cluster_creator_admin_permissions = true
}

# Use the default VPC (already exists in every AWS account)
data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
    filter {
    name = "availability-zone"
    values = [
      "us-east-1a",
      "us-east-1b",
      "us-east-1c",
      "us-east-1d",
      "us-east-1f"
    ]
  }
}