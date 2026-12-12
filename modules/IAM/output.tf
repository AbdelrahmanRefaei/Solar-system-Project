output "eks_role_arn" {
  value = aws_iam_role.eks-cluster-role.arn
}
output "node_role_arn" {
  value = aws_iam_role.Node-eks-policy.arn
}
output "EKS-Tags" {
  value = aws_iam_role.eks-cluster-role.tags
}
output "Node-Tags" {
  value = aws_iam_role.Node-eks-policy.tags
}
