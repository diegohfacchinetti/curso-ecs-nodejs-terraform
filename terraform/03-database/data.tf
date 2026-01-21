data "aws_caller_identity" "current" {}

data "aws_availability_zones" "all" {}


data "terraform_remote_state" "network" {
    backend = "s3"

    config = {
      bucket = "colocar nome do bucket que você criou no remote state"
      key    = "curso-ecs-nodejs-terr/${var.enviroment}/network/terraform.tfstate"
      region = var.aws_region
    }
}


data "terraform_remote_state" "bastion_host" {
    backend = "s3"

    config = {
      bucket = "colocar nome do bucket que você criou no remote state"
      key    = "curso-ecs-nodejs-terr/${var.enviroment}/bastion-host/terraform.tfstate"
      region = var.aws_region
    }
}
