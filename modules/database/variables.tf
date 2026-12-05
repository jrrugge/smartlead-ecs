variable "allocated_storage" {
  type        = number
  description = "Disk size in GB."
  default     = 20
}

variable "backup_retention_days" {
  type        = number
  description = "How many days of automatic backups to keep."
  default     = 7
}

variable "db_name" {
  type        = string
  description = "Name of the database created inside Postgres."
  default     = "smartlead"
}

variable "deletion_protection" {
  type        = bool
  description = "Block deletion and keep a final snapshot. Off for dev, on for prod."
  default     = false
}

variable "engine_version" {
  type        = string
  description = "Postgres major version."
  default     = "16"
}

variable "instance_class" {
  type        = string
  description = "Size of the database server."
  default     = "db.t4g.micro"
}

variable "multi_az" {
  type        = bool
  description = "Run a standby copy in a second zone. Off for dev, on for prod."
  default     = false
}

variable "name" {
  type        = string
  description = "Prefix for resource names, for example smartlead-dev."
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnets to place the database in."
}

variable "username" {
  type        = string
  description = "Admin username."
  default     = "smartlead"
}

variable "vpc_id" {
  type        = string
  description = "The VPC the database lives in."
}