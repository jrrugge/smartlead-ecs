output "deploy_role_arns" {
  description = "Deploy role ARN for each environment."
  value       = { for env, role in aws_iam_role.deploy : env => role.arn }
}

output "github_oidc_provider_arn" {
  description = "ARN of the GitHub identity provider."
  value       = local.oidc_provider_arn
}

output "plan_role_arn" {
  description = "Read-only role used for pull request plans."
  value       = aws_iam_role.plan.arn
}

output "state_bucket" {
  description = "Name of the Terraform state bucket."
  value       = aws_s3_bucket.state.bucket
}

output "ecr_repository_url" {
  description = "Where the app image is pushed."
  value       = aws_ecr_repository.app.repository_url
}