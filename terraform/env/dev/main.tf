terraform {
  required_providers {
    aws = {
      version = "~>6.28.0"
    }
  }
  backend "s3" {
    bucket         = "ecommerce-dev-bucket-123456789"
    key            = "ecommerce/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "tf-locks-dev"
  }
}

provider "aws" {
  region = var.region
}

module "rds" {
  source      = "../../modules/rds"
  db_password = var.db_password
}

module "ecr" {
  source   = "../../modules/ecr"
  services = ["frontend", "backend"]
}


# module "sm" {
#   source              = "../../modules/sm"
#   environment         = "dev"
#   db_instance_id      = module.rds.db_instance_id
#   db_endpoint         = module.rds.db_instance_endpoint
#   ecr_repository_uris = module.ecr.ecr_repository_urls
# }

# module "ecs" {
#   source      = "../../modules/ecs"
#   environment = "dev"
#   app_image   = module.ecr.ecr_repository_urls["frontend"] # Use the frontend      
#   backend_image = module.ecr.ecr_repository_urls["backend"] # Use the backend
#   database_url = var.database_url
#   secret_key = var.secret_key
# }
