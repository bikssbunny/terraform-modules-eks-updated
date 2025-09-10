variable "aws_region" { type = string }
variable "cluster_name" { type = string }
variable "tags" { type = map(string) }
variable "vpc_cidr" { type = string }
variable "availability_zones" { type = list(string) }
variable "public_subnets_cidrs" { type = list(string) }
variable "private_subnets_cidrs" { type = list(string) }
variable "enable_dns_hostnames" { type = bool }
variable "enable_dns_support" { type = bool }

variable "security_groups" {
  type        = any
  description = "A map defining security groups and their rules."
}

variable "vpc_endpoints" {
  type        = any
  description = "A map defining the VPC endpoints to create."
}

variable "cluster_version" { type = string }
variable "endpoint_private_access" { type = bool }
variable "endpoint_public_access" { type = bool }
variable "enabled_cluster_log_types" { type = list(string) }
variable "node_group_instance_types" { type = list(string) }
variable "node_group_desired" { type = number }
variable "node_group_min" { type = number }
variable "node_group_max" { type = number }
variable "ami_type" { type = string }
variable "ec2_ssh_key_name" { type = string }