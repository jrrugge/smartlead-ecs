bake_time_minutes   = 5
desired_count       = 2
domain_name         = "smartlead-prod.cloudenglabs.dev"
environment         = "prod"
image_tag           = "0.1.0"
project             = "smartlead-ecs"
region              = "us-east-1"
test_allowed_cidrs  = ["0.0.0.0/0"]
zone_name           = "cloudenglabs.dev"

# Demo values so the project fits the AWS free plan.
# The comment on each line is what you would use in real production.
db_backup_retention_days = 1      # real world: 7 or more
db_multi_az              = false  # real world: true, a standby database in a second zone
deletion_protection      = false  # real world: true, so nobody deletes prod by accident
single_nat_gateway       = true   # real world: false, one NAT gateway per zone