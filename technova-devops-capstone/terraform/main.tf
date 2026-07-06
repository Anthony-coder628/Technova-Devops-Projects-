terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

module "vpc" {
  source          = "./modules/vpc"
  project_name    = var.project_name
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

module "security" {
  source       = "./modules/security"
  vpc_id       = module.vpc.vpc_id
  project_name = var.project_name
}

module "alb" {
  source            = "./modules/alb"
  vpc_id            = module.vpc.vpc_id
  public_subnets    = module.vpc.public_subnet_ids
  alb_sg_id         = module.security.alb_sg_id
  project_name      = var.project_name
}

module "ec2" {
  source            = "./modules/ec2"
  subnet_id         = module.vpc.private_subnet_ids[0]
  ec2_sg_id         = module.security.ec2_sg_id
  instance_type     = var.instance_type
  project_name      = var.project_name
}

module "rds" {
  source            = "./modules/rds"
  db_subnet_ids     = module.vpc.private_subnet_ids
  rds_sg_id         = module.security.rds_sg_id
  db_username       = var.db_username
  db_password       = var.db_password
  project_name      = var.project_name
}

module "s3" {
  source       = "./modules/s3"
  project_name = var.project_name
}