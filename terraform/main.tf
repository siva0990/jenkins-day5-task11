
terraform {
  backend "s3" {}

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "environment" {
  for_each = toset([var.environment])

  bucket = "siva-task11-590852515231-${each.key}"

  tags = {
    Name        = "siva-task11-590852515231-${each.key}"
    Environment = each.key
    Project     = "Assignment11"
    ManagedBy   = "Terraform"
  }
}

