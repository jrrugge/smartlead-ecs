variable "create_github_oidc_provider" {
  description = "Create the GitHub identity provider. Set to false if your AWS account already has one."
  type        = bool
  default     = true
}

variable "github_owner" {
  description = "GitHub user or organisation that owns the repository."
  type        = string
}

variable "github_repo" {
  description = "Name of the GitHub repository that is allowed to deploy."
  type        = string
}

variable "github_repo_claim" {
  description = "Only set this if GitHub issues repository-ID based subject claims. Defaults to owner/repo."
  type        = string
  default     = null
}

variable "project" {
  description = "Short name that prefixes every resource."
  type        = string
  default     = "smartlead"
}

variable "region" {
  description = "AWS region to build in."
  type        = string
  default     = "us-east-1"
}
