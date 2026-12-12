terraform {
  backend "s3" {
    bucket = "terraform-ssp-s3"
    key    = "terraform.tfstate.json"
    region = "us-east-1"
  }
}
