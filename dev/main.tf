provider "aws" {
  region = var.region
}

terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

module "vpc" { // VPC + subnets + IGW + RT
  source              = "../modules/vpc"
  cidr                = var.vpc_cidr
  public_subnets      = var.public_subnets
  private_subnets     = var.private_subnets
  nat_gateway_ids_map = module.nat.nat_gateway_ids_map
  prefix              = local.prefix
  tags                = local.common_tags
}

module "nat" {
  source                = "../modules/nat"
  public_subnets        = var.public_subnets
  public_subnet_ids_map = module.vpc.public_subnet_ids_map
  prefix                = local.prefix
  tags                  = local.common_tags
}

module "vpc_endpoint" {
  source            = "../modules/vpc_endpoint"
  region            = var.region
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.private_subnet_ids
  vpc_cidr          = var.vpc_cidr
  prefix            = local.prefix
  tags              = local.common_tags
}

module "ssm_host" {
  source    = "../modules/ssm_host"
  vpc_id    = module.vpc.vpc_id
  subnet_id = module.vpc.public_subnet_ids[0]
  prefix    = local.prefix
  tags      = local.common_tags
}

module "server" {
  source                   = "../modules/server"
  vpc_id                   = module.vpc.vpc_id
  ssh_allowed_sg_ids       = [module.ssm_host.sg_id]
  http_allowed_cidr_blocks = [var.vpc_cidr]
  subnet_id                = module.vpc.private_subnet_ids[1]
  prefix                   = local.prefix
  tags                     = local.common_tags
}

module "rds" {
  source                     = "../modules/rds"
  vpc_id                     = module.vpc.vpc_id
  ingress_security_group_ids = [module.ssm_host.sg_id, module.server.sg_id]
  db_subnet_group_subnet_ids = module.vpc.private_subnet_ids
  db_username                = var.db_username
  db_password                = var.db_password
  prefix                     = local.prefix
  tags                       = local.common_tags
}

module "s3_bucket" {
  source                      = "../modules/s3_bucket"
  cloudfront_distribution_arn = module.cloudfront.distribution_arn
  bucket_name                 = "${local.prefix}-bucket"
  tags                        = local.common_tags
}

module "cloudfront_oac" {
  source = "../modules/cloudfront_oac"
  prefix = local.prefix
}

module "cloudfront" {
  source             = "../modules/cloudfront"
  bucket_domain_name = module.s3_bucket.bucket_domain_name
  oac_id             = module.cloudfront_oac.oac_id
  nlb_dns_name       = module.nlb.nlb_dns_name
  tags               = local.common_tags
}

module "nlb" {
  source             = "../modules/nlb"
  prefix             = local.prefix
  app_instance_type  = "t3.micro"
  app_sg_id          = module.server.sg_id
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
  vpc_id             = module.vpc.vpc_id
  tags               = local.common_tags
}


