terraform {
  backend "s3" {
    bucket = "terraform-ssp-s3"
    key    = "arn:aws:s3:::terraform-ssp-s3"
    region = "us-east-1"
  }
}
