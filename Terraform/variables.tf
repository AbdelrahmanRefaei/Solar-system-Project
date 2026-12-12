variable "eks-role-policy" {
  type        = any
  description = "Assume Role Policy-EKS"
}
variable "node-role-policy" {
  type        = any
  description = "Assume Role Policy-Node"
}
variable "name-prefix" {
  type        = string
  description = "Name for Resources"
}
variable "tags" {
  type        = map(string)
  description = "Tags for Resources"
}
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

variable "node-arn" {
  type        = string
  description = "Node ARN"
}
variable "region" {
  type        = string
  description = "Pass region to providers"
  default     = "us-east-1"
}
variable "name_prefix" {
  type        = string
  description = "Names for all the resources"
  default     = "golf"
}
variable "vpc_cidr" {
  type        = string
  description = "VPC-CIDR"
  default     = "10.0.0.0/16"
}
variable "availability_z" {
  description = "AZS"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}
variable "pub_subnet_cidr" {
  description = "CIDR-SUBNET"
  type        = list(string)
}
variable "priv_subnet_cidr" {
  description = "CIDR-SUBNET"
  type        = list(string)
}
variable "cidr_rt" {
  description = "RT-CIDR"
  type        = string
  default     = "0.0.0.0/0"
}
variable "nat_per_az" {
  description = "NGW Per AZ"
  type        = bool
  default     = true
}
variable "instance_type" {
  description = "Instance Type"
  type        = string
  default     = "t3-micro"
}
variable "ports" {
  description = "Ports"
  type        = list(string)
  default     = ["443", "80", "3000"]
}

