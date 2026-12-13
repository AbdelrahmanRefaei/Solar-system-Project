resource "aws_eks_cluster" "EKS-Terraform" {
  name = var.cluster_name
  bootstrap_self_managed_addons = false
  vpc_config {
    endpoint_private_access = true
    endpoint_public_access  = true
    public_access_cidrs     = ["0.0.0.0/0"] # or your restricted CIDR list
    subnet_ids              = var.subnet_ids
  }
  access_config {
    authentication_mode = var.auth_mode
  }
  compute_config {
    enabled       = true
    node_pools    = var.node_pools
    node_role_arn = var.node-arn # or your node role ARN variable/output
  }

  kubernetes_network_config {
    elastic_load_balancing {
      enabled = true
    }
  }

  storage_config {
    block_storage {
      enabled = true
    }
  }
  role_arn = var.cluster_role_arn
}


resource "aws_eks_access_entry" "github_actions" {
  cluster_name  = var.cluster_name
  principal_arn = var.github_actions_iam_user_arn
  type          = "STANDARD"

  depends_on = [aws_eks_cluster.EKS-Terraform] # replace with your cluster resource name if different
}

resource "aws_eks_access_policy_association" "github_actions_admin" {
  cluster_name  = var.cluster_name
  principal_arn = var.github_actions_iam_user_arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }

  depends_on = [aws_eks_access_entry.github_actions]
}