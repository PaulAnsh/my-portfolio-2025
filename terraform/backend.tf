terraform {
  backend "s3" {
    bucket         = "my-portfolio-tfstate-anshp-cloudlocation"
    key            = "portfolio/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    use_lockfile = true
   # dynamodb_table = "terraform-state-lock"
  }
}