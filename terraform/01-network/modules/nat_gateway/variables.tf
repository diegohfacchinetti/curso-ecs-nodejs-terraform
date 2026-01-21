variable "vpc_name" {
    description = "Assigns a neme to the VPC associated with NAT instances, facilitating easier identification. Defaults to 'terraform-vpc'"
    type = string
    default = "terraform-vpc"
}

variable "az_count" {
    description = "Specifies the number of Availability zones across wich the NAT Gateways"
    type = number
    validation {
        condition  = var.az_count > 0 && var.az_count < 4
        error_message = "az_count must be greater than 0 and lesser than 4"
    }
}

variable "public_subnet_ids" {
    description = "List of IDs for public subnets"
    type = list(string)
}
