variable "aws_region" {
  type = string
}
variable "cluster_name" {
  type = string
}
variable "cluster_version" {
  type = string
}
variable "cluster_role_arn" {
  type = string
}
variable "private_subnet_ids" {
  type = list(string)
}
variable "endpoint_private_access" {
  type = bool
}
variable "endpoint_public_access" {
  type = bool
}
variable "enabled_cluster_log_types" {
  type = list(string)
}
variable "node_group_role_arn" {
  type = string
}
variable "node_group_sg_id" {
  type = string
}
variable "node_group_desired" {
  type = number
}
variable "node_group_min" {
  type = number
}
variable "node_group_max" {
  type = number
}
variable "node_group_instance_types" {
  type = list(string)
}
variable "ami_type" {
  type = string
}
variable "ec2_ssh_key_name" {
  type = string
}
variable "tags" {
  type = map(string)
}