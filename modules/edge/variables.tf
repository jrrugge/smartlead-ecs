variable "container_port" {
  type        = number
  description = "Port the app listens on inside the container."
  default     = 8080
}

variable "deletion_protection" {
  type        = bool
  description = "Block deletion of the load balancer. Off for dev, on for prod."
  default     = false
}

variable "domain_name" {
  type        = string
  description = "Your app's domain, for example smartlead.example.com. Leave empty to use plain HTTP on the load balancer address."
  default     = ""
}

variable "health_check_path" {
  type        = string
  description = "URL the load balancer calls to check the app is healthy."
  default     = "/actuator/health"
}

variable "name" {
  type        = string
  description = "Prefix for resource names, for example smartlead-dev."
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Public subnets for the load balancer."
}

variable "test_allowed_cidrs" {
  type        = list(string)
  description = "Who can reach the test listener. Restrict this to your own IP if you can."
  default     = ["0.0.0.0/0"]
}

variable "test_port" {
  type        = number
  description = "Port of the test listener."
  default     = 8443
}

variable "vpc_id" {
  type        = string
  description = "The VPC the load balancer lives in."
}

variable "zone_name" {
  type        = string
  description = "The Route 53 hosted zone that holds your domain, for example example.com."
  default     = ""
}