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