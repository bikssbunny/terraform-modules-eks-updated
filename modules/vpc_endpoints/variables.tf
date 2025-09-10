variable "aws_region" {
  type = string
}
variable "cluster_name" {
  type = string
}
variable "vpc_id" {
  type = string
}
variable "private_subnet_ids" {
  type = list(string)
}
variable "private_route_table_id" {
  type = string
}
variable "endpoints_sg_id" {
  type = string
}
variable "vpc_endpoints" {
  type = any
}
variable "tags" {
  type = map(string)
}