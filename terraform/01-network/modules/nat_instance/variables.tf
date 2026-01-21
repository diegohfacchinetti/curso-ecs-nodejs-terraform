variable "env" {
    description = "Designates the deployment environment(e.g., 'dev', 'test', 'prod')"
    type = string
    default = "dev"
}
variable "vpc_id" {
    description = "Specifies the ID of the VPC where NAT instances eill be deployed"
    type = string
    default = "terraform-vpc"
}
variable "vpc_name" {
    description = "Assigns a neme to the VPC associated with NAT instances, facilitating easier identification. Defaults to 'terraform-vpc'"
    type = string
    default = "terraform-vpc"
}

variable "public_subnet_ids" {
    description = "List of IDs for public subnets"
    type = list(string)
}
variable "nat_instance_count" {
    description = "Determine how many NAT instances will be placed"
    type = number
    default = 2
    validation {
        condition  = var.nat_instance_count > 0 && var.nat_instance_count < 4
        error_message = "must be greater than 0 and lesser than 4"
    }
}
variable "nat_instance_type" {
    description = "Defines the EC2 instance type used for NAT instances"
    type = string
    default = "t4g.nano"
}
