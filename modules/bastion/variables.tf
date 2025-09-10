variable "cluster_name" {
  type = string
}
variable "public_subnet_id" {
  type = string
}
variable "bastion_sg_id" {
  type = string
}
variable "instance_type" {
  type = string
}
variable "ec2_ssh_key_name" {
  type = string
}
variable "tags" {
  type = map(string)
}