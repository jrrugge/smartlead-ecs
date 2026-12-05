variable "db_multi_az" {
  type        = bool
  description = "Run a standby database in a second zone."
}

variable "deletion_protection" {
  type        = bool
  description = "Protect the database and load balancer from deletion."
}

variable "domain_name" {
  type        = string
  description = "Domain for this environment. Leave empty for plain HTTP."
}

variable "environment" {
  type        = string
  description = "Environment name: dev or prod."
}

variable "project" {
  type        = string
  description = "Name prefix for every resource."
}

variable "region" {
  type        = string
  description = "AWS region to deploy into."
}

variable "single_nat_gateway" {
  type        = bool
  description = "One shared NAT gateway (cheaper) or one per zone (resilient)."
}

variable "test_allowed_cidrs" {
  type        = list(string)
  description = "Who can reach the test listener."
}

variable "zone_name" {
  type        = string
  description = "Route 53 hosted zone for the domain. Leave empty for plain HTTP."
}

variable "bake_time_minutes" {
  type        = number
  description = "How long the old version waits after a release, ready for a rollback."
}

variable "desired_count" {
  type        = number
  description = "How many copies of the app to run."
}

variable "image_tag" {
  type        = string
  description = "Version of the app image to run, for example 0.1.0."
}

variable "db_backup_retention_days" {
  description = "Days to keep database backups. The free plan allows 1."
  type        = number
  default     = 7
}