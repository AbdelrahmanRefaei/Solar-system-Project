variable "region" {
  type    = string
  default = "us-east-1"
}

variable "name_prefix" {
  type    = string
  default = "golf"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "availability_z" {
  type    = list(string)
  default = ["us-east-1a", "us-east-1b"]
}

variable "pub_subnet_cidr" {
  type = list(string)
}

variable "priv_subnet_cidr" {
  type = list(string)
}

variable "cidr_rt" {
  type    = string
  default = "0.0.0.0/0"
}

variable "nat_per_az" {
  type    = bool
  default = true
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ports" {
  type    = list(string)
  default = ["443", "80", "3000"]
}