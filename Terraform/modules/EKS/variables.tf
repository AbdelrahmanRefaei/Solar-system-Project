variable "cluster_role_arn" {
  description = "IAM role ARN for EKS cluster"
  type        = string
}

variable "cluster_name" {
  description = "Cluster Name"
  type        = string
}

variable "auth_mode" {
  description = "Authentication mode"
  type        = string
}

variable "node_pools" {
  description = "Node Pools"
  type        = list(string)
}

variable "node-arn" {
  type        = string
  description = "Node ARN"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Subnet IDs"
}