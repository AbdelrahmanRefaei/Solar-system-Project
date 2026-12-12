terraform {
  backend "s3" {
    bucket = "terraform-ssp-s3"
    key    = "Terraform/terraform.tfstate"
    region = "us-east-1"
  }
}
