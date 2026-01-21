locals {
  namespaced_service_name = "${var.service_name}-${var.enviroment}"

  # Network 
  vpc = data.terraform_remote_state.network.outputs.vpc
  subnets = data.terraform_remote_state.network.outputs.subnets
  bastion_host_sg_id = lookup(data.terraform_remote_state.bastion_host.outputs, "security_group_id", "")
  #availability_zones = data.terraform_remote_state.network.outputs.selected_availability_zones

  sorted_availability_zones = sort(data.aws_availability_zones.all.names)

  common_tags = {
    Project    = "AWS ECS Fargate with Terraform"
    Component  = "Database"
    CreatedAt  = "2025-08-17"
    ManagedBy  = "IAC-Terraform"
    Owner      = "D. H. Facchinetti"
    Repository = "Not defined"
    Env        = var.enviroment
  }
}

