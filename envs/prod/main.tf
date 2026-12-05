locals {
  name = "${var.project}-${var.environment}"
}

data "aws_ecr_repository" "app" {
  name = "${var.project}-app"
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
  backup_retention_days = var.db_backup_retention_days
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

module "ecs_service" {
  source = "../../modules/ecs-service"

  name               = local.name
  region             = var.region
  vpc_id             = module.network.vpc_id
  private_subnet_ids = module.network.private_subnet_ids

  image             = "${data.aws_ecr_repository.app.repository_url}:${var.image_tag}"
  desired_count     = var.desired_count
  bake_time_minutes = var.bake_time_minutes

  alb_security_group_id         = module.edge.alb_security_group_id
  alb_arn_suffix                = module.edge.alb_arn_suffix
  blue_target_group_arn         = module.edge.blue_target_group_arn
  blue_target_group_arn_suffix  = module.edge.blue_target_group_arn_suffix
  green_target_group_arn        = module.edge.green_target_group_arn
  green_target_group_arn_suffix = module.edge.green_target_group_arn_suffix
  production_listener_rule_arn  = module.edge.production_listener_rule_arn
  test_listener_rule_arn        = module.edge.test_listener_rule_arn

  db_address           = module.database.address
  db_name              = module.database.db_name
  db_port              = module.database.port
  db_secret_arn        = module.database.master_user_secret_arn
  db_security_group_id = module.database.security_group_id

  queue_arn  = module.queue.queue_arn
  queue_name = module.queue.queue_name
  queue_url  = module.queue.queue_url

    app_version = var.image_tag
}