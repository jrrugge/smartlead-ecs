variable "alb_arn_suffix" {
  type        = string
  description = "Load balancer ID used by CloudWatch alarms."
}

variable "alb_security_group_id" {
  type        = string
  description = "The load balancer's security group."
}

variable "bake_time_minutes" {
  type        = number
  description = "How long the old version waits after the switch, ready for a rollback."
  default     = 5
}

variable "blue_target_group_arn" {
  type        = string
  description = "First target group."
}

variable "blue_target_group_arn_suffix" {
  type        = string
  description = "First target group ID used by CloudWatch alarms."
}

variable "container_port" {
  type        = number
  description = "Port the app listens on."
  default     = 8080
}

variable "cpu" {
  type        = number
  description = "CPU units for each task (1024 = one vCPU)."
  default     = 512
}

variable "db_address" {
  type        = string
  description = "Database hostname."
}

variable "db_name" {
  type        = string
  description = "Database name."
}

variable "db_port" {
  type        = number
  description = "Database port."
  default     = 5432
}

variable "db_secret_arn" {
  type        = string
  description = "Secrets Manager secret that holds the database login."
}

variable "db_security_group_id" {
  type        = string
  description = "The database's security group."
}

variable "desired_count" {
  type        = number
  description = "How many copies of the app to run."
  default     = 2
}

variable "enable_fake_hf" {
  type        = bool
  description = "Use the built-in fake analyser instead of calling Hugging Face."
  default     = true
}

variable "green_target_group_arn" {
  type        = string
  description = "Second target group."
}

variable "green_target_group_arn_suffix" {
  type        = string
  description = "Second target group ID used by CloudWatch alarms."
}

variable "image" {
  type        = string
  description = "Full image address with tag."
}

variable "log_retention_days" {
  type        = number
  description = "How long to keep the app's logs."
  default     = 14
}

variable "memory" {
  type        = number
  description = "Memory for each task in MiB."
  default     = 1024
}

variable "name" {
  type        = string
  description = "Prefix for resource names, for example smartlead-dev."
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnets the tasks run in."
}

variable "production_listener_rule_arn" {
  type        = string
  description = "Rule that sends real traffic."
}

variable "queue_arn" {
  type        = string
  description = "ARN of the message queue."
}

variable "queue_name" {
  type        = string
  description = "Name of the message queue."
}

variable "queue_url" {
  type        = string
  description = "URL of the message queue."
}

variable "region" {
  type        = string
  description = "AWS region."
}

variable "test_listener_rule_arn" {
  type        = string
  description = "Rule that sends test traffic."
}

variable "vpc_id" {
  type        = string
  description = "The VPC the tasks run in."
}

variable "app_version" {
  type        = string
  description = "Version label the running app reports at /actuator/info."
}