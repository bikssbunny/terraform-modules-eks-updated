provider "aws" {
  region = var.aws_region
}

# 1. Create Networking
module "vpc" {
  source = "./modules/vpc"

  aws_region      = var.aws_region
  cluster_name    = var.cluster_name
  vpc_cidr_block  = var.vpc_cidr_block
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

# 2. Create Security Groups within the VPC
module "security_groups" {
  source = "./modules/security_groups"

  cluster_name   = var.cluster_name
  vpc_id         = module.vpc.vpc_id
  vpc_cidr_block = module.vpc.vpc_cidr_block
}

# 3. Create VPC Endpoints for private connectivity
module "vpc_endpoints" {
  source = "./modules/vpc_endpoints"

  aws_region             = var.aws_region
  cluster_name           = var.cluster_name
  vpc_id                 = module.vpc.vpc_id
  private_subnet_ids     = module.vpc.private_subnet_ids
  private_route_table_id = module.vpc.private_route_table_id
  vpc_endpoints_sg_id    = module.security_groups.vpc_endpoints_sg_id
}

# 4. Create IAM Roles
module "iam" {
  source = "./modules/iam"

  cluster_name = var.cluster_name
}

# 5. Create the EKS cluster and node group
module "eks" {
  source = "./modules/eks"

  cluster_name              = var.cluster_name
  cluster_version           = var.cluster_version
  cluster_role_arn          = module.iam.eks_cluster_role_arn
  node_group_role_arn       = module.iam.node_group_role_arn
  private_subnet_ids        = module.vpc.private_subnet_ids
  node_group_sg_id          = module.security_groups.node_group_sg_id
  node_group_desired        = var.node_group_desired
  node_group_min            = var.node_group_min
  node_group_max            = var.node_group_max
  node_group_instance_types = var.node_group_instance_types
  aws_region                = var.aws_region

  depends_on = [module.vpc_endpoints]
}