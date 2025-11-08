terraform {
  required_version = ">= 1.5.0"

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

locals {
  repo_id_prefix = "${var.project_name}-${var.environment}-"
}

resource "aws_ecr_repository" "ecr_repository" {
  name                 = local.repo_id_prefix + "repo"
  image_tag_mutability = "MUTABLE"

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}