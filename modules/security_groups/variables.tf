variable "vpc_id" {
  type = string
}
variable "security_groups" {
  type = any
}
variable "tags" {
  type = map(string)
}