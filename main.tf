
provider "aws" {
  profile = "default"
  region  = var.region
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr_block             = var.vpc_cidr_block
  public_subnet_cidr_blocks  = var.public_subnet_cidr_blocks
  private_subnet_cidr_blocks = var.private_subnet_cidr_blocks
  resource_tags              = var.resource_tags
  region                     = var.region
  availability_zones         = var.azs
  enable_ngw                 = true
}


module "eks" {
  source = "./modules/eks"

  subnets_ids   = module.vpc.private_subnet_ids
  resource_tags = var.resource_tags
  region        = var.region


  eks_version = "1.31"

  # Managed Node Group
  node_instance_types = var.node_instance_types
  node_capacity_type  = var.node_capacity_type
  node_desired_size   = var.node_desired_size
  node_min_size       = var.node_min_size
  node_max_size       = var.node_max_size
  node_disk_size      = var.node_disk_size

  eks_admin_user_name = var.eks_admin_user_name
}
