provider "aws" {
  region = var.region
}

# Remote backend for storing Terraform state securely
terraform {
  required_version = ">= 1.0"

  backend "s3" {
    bucket         = "jackpot-terraform-state-minhal"
    key            = "prod/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "tf-locks"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
