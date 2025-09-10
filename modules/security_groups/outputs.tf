output "node_group_sg_id" { value = aws_security_group.eks_node_group.id }
output "vpc_endpoints_sg_id" { value = aws_security_group.vpc_endpoints.id }