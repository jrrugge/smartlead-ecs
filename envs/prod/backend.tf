terraform {
  backend "s3" {
    key          = "envs/prod/terraform.tfstate"
    use_lockfile = true
  }
}