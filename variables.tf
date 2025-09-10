variable "aws_region" {
  type        = string
  description = "AWS region for deployment."
}

variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster."
}

variable "tags" {
  type        = map(string)
  description = "A map of tags to apply to all resources."
}

variable "ec2_ssh_key_name" {
  type        = string
  description = "EC2 Key Pair name for SSH access."
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC."
}

variable "availability_zones" {
  type        = list(string)
  description = "List of availability zones to use."
}

variable "public_subnets_cidrs" {
  type        = list(string)
  description = "CIDR blocks for public subnets."
}

variable "private_subnets_cidrs" {
  type        = list(string)
  description = "CIDR blocks for private subnets."
}

variable "enable_dns_hostnames" {
  type        = bool
  description = "Enable DNS hostnames in the VPC."
}

variable "enable_dns_support" {
  type        = bool
  description = "Enable DNS support in the VPC."
}

variable "bastion_instance_type" {
  type        = string
  description = "EC2 instance type for the bastion host."
}

variable "bastion_ingress_cidr" {
  type        = list(string)
  description = "CIDR block to allow SSH access to the bastion."
}

variable "security_groups" {
  type        = any
  description = "A map defining security groups and their rules."
}

variable "vpc_endpoints" {
  type        = any
  description = "A map defining the VPC endpoints to create."
}

variable "cluster_version" {
  type        = string
  description = "Kubernetes version for the EKS cluster."
}

variable "endpoint_private_access" {
  type        = bool
  description = "Enable private access to the cluster endpoint."
}

variable "endpoint_public_access" {
  type        = bool
  description = "Enable public access to the cluster endpoint."
}

variable "enabled_cluster_log_types" {
  type        = list(string)
  description = "List of control plane logs to enable."
}

variable "node_group_instance_types" {
  type        = list(string)
  description = "Instance types for the worker nodes."
}

variable "node_group_desired" {
  type        = number
  description = "Desired number of worker nodes."
}

variable "node_group_min" {
  type        = number
  description = "Minimum number of worker nodes."
}

variable "node_group_max" {
  type        = number
  description = "Maximum number of worker nodes."
}

variable "ami_type" {
  type        = string
  description = "AMI type for the worker nodes."
}