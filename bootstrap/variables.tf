variable "github_owner" {
    description = "GitHub user that owns the repository"
    type = string
}

variable "github_repo" {
    description = "Name of the Github repo that is allowed to deploy"
    type = string
}

variable "project" {
    description = "Short name that prefixes every resource."
    type = string
    default = smartlead
}

variable "region" {
    description = "AWS region"
    type = string
    default = "us-east-1"
}