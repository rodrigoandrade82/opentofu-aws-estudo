provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project     = "opentofu-aws-estudo"
      Environment = "dev"
      ManagedBy   = "opentofu"
    }
  }
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "public_access_cidrs" {
  type    = list(string)
  default = []
}

module "network" {
  source = "../../modules/network"

  name = "estudo-dev"
  azs  = ["${var.region}a", "${var.region}b"]
}

module "eks" {
  source = "../../modules/eks"

  name                = "estudo-dev"
  subnet_ids          = module.network.private_subnet_ids
  public_access_cidrs = var.public_access_cidrs
}

output "cluster_name" {
  value = module.eks.cluster_name
}
