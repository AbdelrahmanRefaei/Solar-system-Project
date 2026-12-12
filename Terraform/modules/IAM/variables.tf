variable "node_role_policy" {
  type = any
}

variable "eks_role_policy" {
  type = any
}

variable "name_prefix" {
  type = string
}


variable "tags" {
  type = map(string)
}