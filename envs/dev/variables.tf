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