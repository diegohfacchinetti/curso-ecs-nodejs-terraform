locals {
  namespaced_service_name = "${var.service_name}-${var.enviroment}"

  # Network 
  vpc = data.terraform_remote_state.network.outputs.vpc
  subnets = data.terraform_remote_state.network.outputs.subnets

  common_tags = {
    Project    = "AWS ECS Fargate with Terraform"
    Component  = "Bastion Host"
    CreatedAt  = "2025-08-17"
    ManagedBy  = "IAC-Terraform"
    Owner      = "D. H. Facchinetti"
    Repository = "Not defined"
    Env        = var.enviroment
  }
}