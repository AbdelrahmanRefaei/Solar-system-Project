
output "vpc_id" {
  value = module.VPC.vpc_id
}

output "private_subnet_ids" {
  value = module.VPC.private_subnet_ids
}

output "cluster_name" {
  value = module.EKS.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.EKS.cluster_endpoint
}

output "eks_cluster_security_group_id" {
  value = module.EKS.cluster_security_group_id
}
output "eks_role_arn" {
  value = module.iam.eks_role_arn
}

output "node_role_arn" {
  value = module.iam.node_role_arn
}