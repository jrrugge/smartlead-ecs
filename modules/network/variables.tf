variable "az_count" {
  type        = number
  description = "How many availability zones to spread across."
  default     = 2
}

variable "name" {
  type        = string
  description = "Prefix for resource names, for example smartlead-dev."
}

variable "single_nat_gateway" {
  type        = bool
  description = "One shared NAT gateway (cheaper, for dev) or one per zone (resilient, for prod)."
  default     = true
}

variable "vpc_cidr" {
  type        = string
  description = "IP range for the whole network."
  default     = "10.0.0.0/16"
}