output "security_group_ids" {
  description = "A map of security group friendly names to their IDs."
  value       = { for k, v in aws_security_group.this : k => v.id }
}