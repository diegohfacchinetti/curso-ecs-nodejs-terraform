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

variable "db_name" {
  description = "The name of database"
  type        = string
  default     = "Gate-Derinkuyu"
}

variable "db_user" {
  description = "The name of duser account"
  type        = string
  default     = "Gate-Derinkuyu"
}

variable "db_backup_retention" {
  description = "retention period"
  type = number
  default = 180
}

variable "db_skip_final_snapshot" {
  description = "enabled snapshot"
  type = bool
  default = true
}

variable "db_machine" {
  description = "type instance RDS"
  type = string
  default = "db.t3.medium"
}

variable "db_public_accessible" {
  description = "enabled public access"
  type = bool
  default = false
}

variable "db_engine" {
  description = "specifies the database engine"
  type = object({
    engine = string
    version = string
  })
  default = {
    engine = "aurora-postgresql"
    version = "16"
  }
}

variable "az_count" {
  description = "The number of availability zones (AZ's)"
  type = number
  default = 1
}