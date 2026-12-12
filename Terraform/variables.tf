# IAM Variables

variable "node_role_policy" {
  type        = any
  description = "Assume Role Policy for Node"
}

variable "eks_role_policy" {
  type        = any
  description = "Assume Role Policy for EKS"
}

variable "tags" {
  type        = map(string)
  description = "Tags for resources"
}

# General Variables

variable "name_prefix" {
  type        = string
  description = "Resource name prefix"
  default     = "golf"
}

# EKS Variables

variable "cluster_name" {
  type        = string
  description = "EKS cluster name"
}

variable "auth_mode" {
  type        = string
  description = "EKS authentication mode"
}

variable "node_pools" {
  type        = list(string)
  description = "EKS node pools"
}