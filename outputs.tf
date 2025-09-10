output "cluster_endpoint" {
  description = "The endpoint for your EKS Kubernetes API server."
  value       = module.eks.cluster_endpoint
}

output "kubeconfig_filename" {
  description = "The name of the generated kubeconfig file to use with kubectl."
  value       = module.eks.kubeconfig_filename
}

output "region" {
  description = "The AWS region the cluster is deployed in."
  value       = var.aws_region
}

output "bastion_public_ip" {
  description = "Public IP address of the bastion host."
  value       = module.bastion.bastion_public_ip
}

output "bastion_instance_id" {
  description = "Instance ID of the bastion host, used for SSM."
  value       = module.bastion.bastion_instance_id
}