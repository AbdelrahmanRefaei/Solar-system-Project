variable "cluster_role_arn" {
  description = "IAM role ARN for EKS cluster"
  type        = string
}

variable "cluster_name" {
  description = "Cluster Name"
  type        = string
}

variable "auth_mode" {
  description = "EKS authentication mode (API or API_AND_CONFIG_MAP)"
  type        = string
  default     = "API"
}

variable "node_pools" {
  description = "EKS Auto Mode node pools"
  type        = list(string)
  default     = ["general-purpose", "system"]
}

variable "subnet_ids" {
  description = "Subnet IDs for EKS cluster VPC config"
  type        = list(string)
}

variable "node_role_arn" {
  description = "IAM role ARN for EKS Auto Mode nodes"
  type        = string
}

variable "public_access_cidrs" {
  description = "CIDR blocks allowed to reach the public EKS API endpoint"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "github_actions_iam_user_arn" {
  description = "IAM user or role ARN used by GitHub Actions to access the EKS cluster"
  type        = string
}

