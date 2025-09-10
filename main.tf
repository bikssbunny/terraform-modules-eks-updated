provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source = "./modules/vpc"

  cluster_name          = var.cluster_name
  vpc_cidr              = var.vpc_cidr
  availability_zones    = var.availability_zones
  public_subnets_cidrs  = var.public_subnets_cidrs
  private_subnets_cidrs = var.private_subnets_cidrs
  enable_dns_hostnames  = var.enable_dns_hostnames
  enable_dns_support    = var.enable_dns_support
  tags                  = var.tags
}

module "security_groups" {
  source = "./modules/security_groups"

  vpc_id          = module.vpc.vpc_id
  security_groups = var.security_groups # Pass the entire map of SG definitions
  tags            = var.tags
}

module "vpc_endpoints" {
  source = "./modules/vpc_endpoints"

  aws_region             = var.aws_region
  cluster_name           = var.cluster_name
  vpc_id                 = module.vpc.vpc_id
  private_subnet_ids     = module.vpc.private_subnet_ids
  private_route_table_id = module.vpc.private_route_table_id
  endpoints_sg_id        = module.security_groups.security_group_ids["endpoints"]
  vpc_endpoints          = var.vpc_endpoints
  tags                   = var.tags
}

module "iam" {
  source = "./modules/iam"

  cluster_name = var.cluster_name
  tags         = var.tags
}

module "bastion" {
  source = "./modules/bastion"

  cluster_name     = var.cluster_name
  public_subnet_id = module.vpc.public_subnet_ids[0]
  bastion_sg_id    = module.security_groups.security_group_ids["bastion"]
  instance_type    = var.bastion_instance_type
  ec2_ssh_key_name = var.ec2_ssh_key_name
  tags             = var.tags
}

module "eks" {
  source = "./modules/eks"

  aws_region                = var.aws_region
  cluster_name              = var.cluster_name
  cluster_version           = var.cluster_version
  cluster_role_arn          = module.iam.cluster_role_arn
  private_subnet_ids        = module.vpc.private_subnet_ids
  endpoint_private_access   = var.endpoint_private_access
  endpoint_public_access    = var.endpoint_public_access
  enabled_cluster_log_types = var.enabled_cluster_log_types
  node_group_role_arn       = module.iam.node_group_role_arn
  node_group_sg_id          = module.security_groups.security_group_ids["node_group"]
  node_group_desired        = var.node_group_desired
  node_group_min            = var.node_group_min
  node_group_max            = var.node_group_max
  node_group_instance_types = var.node_group_instance_types
  ami_type                  = var.ami_type
  ec2_ssh_key_name          = var.ec2_ssh_key_name
  tags                      = var.tags

  depends_on = [module.vpc_endpoints]
}