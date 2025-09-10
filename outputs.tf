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