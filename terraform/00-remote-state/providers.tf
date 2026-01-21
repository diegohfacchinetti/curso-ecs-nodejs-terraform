provider "aws" {
  region = "us-east-2"

  default_tags {
    tags = {
      Project = "AWS ECS Fargate with Terraform"
      Component = "Remote State"
      CreatedAt = "2025-08-17"
      ManagedBy = "IAC-Terraform"
      Owner = "D. H. Facchinetti"
      Repository = "Not defined"
    }
  }
}