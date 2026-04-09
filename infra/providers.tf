provider "aws" {
  region = var.aws_region

  default_tags {
    tags = var.tags
  }
}

/*
  backend "s3" {
    bucket         = var.remote_state_bucket
    key            = var.remote_state_key
    region         = var.remote_state_region
    dynamodb_table = var.remote_state_lock_table
    encrypt        = true
  }
  */


