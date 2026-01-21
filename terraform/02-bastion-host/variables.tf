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

variable "service_name" {
  description = "The name of the service"
  type        = string
  default     = "Gate-Derinkuyu"
}

variable "allowed_ip" {
  description = "IP address/CIDR block allowed to SSH into the bastion host."
  type        = string
}


variable "key_name" {
  description = "The name of the SSH key pair used to access the bastion host. Ensure the key exists in AWS EC2 before deployment"
  type        = string
}
