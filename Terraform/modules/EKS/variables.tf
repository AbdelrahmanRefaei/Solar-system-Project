variable "cluster_role_arn" {
  description = "IAM role ARN for EKS cluster"
  type        = string
}
variable "cluster_name" {
  description = "Cluster Name"
  type        = string
}
variable "auth_mode" {
  description = "authentication_mode"
  type        = string
}
variable "node_pools" {
  description = "Node Pools"
  type        = list(string)
}
variable "subnet_ids" {
  type        = list(string)
  description = "Subnets"
}
variable "node-arn" {
  type        = string
  description = "Node ARN"
}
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
}
variable "github_actions_iam_user_arn" {
  type        = string
  description = "IAM user ARN used by GitHub Actions to access the EKS cluster"
}
