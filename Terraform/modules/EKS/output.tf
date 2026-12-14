output "cluster_id" {
  description = "EKS cluster ID"
  value       = aws_eks_cluster.EKS-Terraform.id
}

output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = aws_eks_cluster.EKS-Terraform.endpoint
}

output "cluster_certificate_authority" {
  description = "EKS cluster certificate authority"
  value       = aws_eks_cluster.EKS-Terraform.certificate_authority[0].data
}

output "cluster_security_group_id" {
  description = "EKS cluster security group ID"
  value       = aws_eks_cluster.EKS-Terraform.vpc_config[0].cluster_security_group_id
}s