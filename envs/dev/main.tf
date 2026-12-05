locals {
  name = "${var.project}-${var.environment}"
}

module "network" {
  source = "../../modules/network"

  name               = local.name
  single_nat_gateway = var.single_nat_gateway
}

module "queue" {
  source = "../../modules/queue"

  name = local.name
}

module "database" {
  source = "../../modules/database"

  name                = local.name
  vpc_id              = module.network.vpc_id
  private_subnet_ids  = module.network.private_subnet_ids
  multi_az            = var.db_multi_az
  deletion_protection = var.deletion_protection
}

module "edge" {
  source = "../../modules/edge"

  name                = local.name
  vpc_id              = module.network.vpc_id
  public_subnet_ids   = module.network.public_subnet_ids
  domain_name         = var.domain_name
  zone_name           = var.zone_name
  test_allowed_cidrs  = var.test_allowed_cidrs
  deletion_protection = var.deletion_protection
}