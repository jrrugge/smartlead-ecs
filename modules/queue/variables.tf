variable "max_receive_count" {
  type        = number
  description = "Failed attempts before a message moves to the dead-letter queue."
  default     = 3
}

variable "name" {
  type        = string
  description = "Prefix for resource names, for example smartlead-dev."
}

variable "visibility_timeout_seconds" {
  type        = number
  description = "How long a message is hidden while the app processes it."
  default     = 60
}