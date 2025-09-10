output "cluster_endpoint" {
  description = "EKS cluster endpoint (private)."
  value       = module.eks.cluster_endpoint
}

output "cluster_certificate_authority_data" {
  description = "Certificate authority data for the EKS cluster."
  value       = module.eks.cluster_certificate_authority_data
}

output "kubeconfig_filename" {
  description = "The filename of the generated kubeconfig file."
  value       = module.eks.kubeconfig_filename
}

output "region" {
  description = "AWS region of the cluster."
  value       = var.aws_region
}