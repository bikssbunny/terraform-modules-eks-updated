variable "cluster_name" {
  type = string
}
variable "vpc_cidr" {
  type = string
}
variable "availability_zones" {
  type = list(string)
}
variable "public_subnets_cidrs" {
  type = list(string)
}
variable "private_subnets_cidrs" {
  type = list(string)
}
variable "enable_dns_hostnames" {
  type = bool
}
variable "enable_dns_support" {
  type = bool
}
variable "tags" {
  type = map(string)
}