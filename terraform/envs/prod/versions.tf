terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.60"
    }
  }

  backend "s3" {
    bucket = "shop-platform-tfstate"
    key    = "eks/prod/terraform.tfstate"
    region = "us-east-1"
  }
}
