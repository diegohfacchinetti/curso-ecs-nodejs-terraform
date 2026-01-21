variable "aws_region" {
  description = "AWS region where the resource will be deployed"
  type        = string
  default     = "us-east-2"
}

variable "enviroment" {
  description = "Enviroment this resource => dev, hml or prd"
  type        = string
  default     = "dev"
}


variable "department_name" {
  description = "Name of department responsible for the VPC"
  type        = string
  default     = "engineering"
}

variable "network" {
  description = "General configuration for the network"
  type = object({
    az_count             = number
    cidr_block           = string
    enable_dns_support   = bool
    enable_dns_hostnames = bool
  })
  default = {
    az_count             = 2
    cidr_block           = "10.1.0.0/16"
    enable_dns_support   = false
    enable_dns_hostnames = false
  }

  validation {
    condition     = can(regex("^(([0-9]{1,3}\\.){3}[0-9]{1,3}(\\/([0-9]|[1-2][0-9]|3[0-2]))?)$", var.network.cidr_block))
    error_message = "cidr block is not in a valid format"
  }

  validation {
    condition     = var.network.az_count > 0 && var.network.az_count < 3
    error_message = "The number of availability zones must be between 1 and 3"
  }
}


variable "use_nat_gateway" {
  description = "Whether to use Nat Gateway to connect the private subnet(s) to internet or not"
  type        = bool
  default     = false
}


variable "use_nat_instance" {
  description = "Whether to use Nat instance to connect the private subnet(s) to internet or not"
  type        = bool
  default     = false
}

variable "create_vpc_endpoint" {
  description = "Controls the creation of VPC Endpoints for services like S3, Docker and Cloudwatch. Requires network.enable_dns_support and network.enable_dns_hostnames to be true"
  type        = bool
  default     = false
}