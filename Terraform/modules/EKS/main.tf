resource "aws_eks_cluster" "EKS-Terraform" {
  name                          = var.cluster_name
  role_arn                      = var.cluster_role_arn
  bootstrap_self_managed_addons = false

  vpc_config {
    endpoint_private_access = true
    endpoint_public_access  = true
    public_access_cidrs     = var.public_access_cidrs # e.g. ["0.0.0.0/0"] or restricted CI/office CIDRs
    subnet_ids              = var.subnet_ids          # Pass your private subnets (and public if needed for ELB tags)
  }

  access_config {
    authentication_mode                         = var.auth_mode # "API" or "API_AND_CONFIG_MAP"
    bootstrap_cluster_creator_admin_permissions = true
  }

  compute_config {
    enabled       = true
    node_pools    = var.node_pools # e.g. ["general-purpose", "system"]
    node_role_arn = var.node_role_arn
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

  # Ensure IAM roles and policy attachments exist before creating/destroying the cluster
  depends_on = [
    var.cluster_role_policy_attachments_ready,
    var.node_role_policy_attachments_ready
  ]
}

resource "aws_eks_access_entry" "github_actions" {
  cluster_name  = aws_eks_cluster.EKS-Terraform.name
  principal_arn = var.github_actions_principal_arn # IAM Role ARN (for OIDC) or IAM User ARN
  type          = "STANDARD"
}

resource "aws_eks_access_policy_association" "github_actions_admin" {
  cluster_name  = aws_eks_cluster.EKS-Terraform.name
  principal_arn = aws_eks_access_entry.github_actions.principal_arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }

  depends_on = [aws_eks_access_entry.github_actions]
}