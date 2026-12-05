output "app_url" {
  description = "Where users reach the app."
  value       = module.edge.app_url
}

output "test_url" {
  description = "Where you can try a new version before it goes live."
  value       = module.edge.test_url
}

output "cluster_name" {
  description = "Name of the ECS cluster."
  value       = module.ecs_service.cluster_name
}

output "service_name" {
  description = "Name of the ECS service."
  value       = module.ecs_service.service_name
}