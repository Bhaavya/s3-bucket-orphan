terraform {
  required_version = ">= 1.7.0"

  cloud {
    organization = "Test-ordo"

    workspaces {
      name = "s3-bucket-orphan"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
