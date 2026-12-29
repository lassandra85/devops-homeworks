terraform {
  backend "s3" {
    bucket         = "lassandra85-terraform-state-2026"
    key            = "lesson-8-9/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
