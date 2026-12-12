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
