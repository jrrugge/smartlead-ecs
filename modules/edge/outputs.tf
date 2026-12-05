output "alb_arn_suffix" {
  description = "Used by CloudWatch alarms."
  value       = aws_lb.this.arn_suffix
}

output "alb_dns_name" {
  description = "The address of the load balancer."
  value       = aws_lb.this.dns_name
}

output "alb_security_group_id" {
  description = "The app's service allows traffic from this group."
  value       = aws_security_group.alb.id
}

output "app_url" {
  description = "Where users reach the app."
  value       = local.https ? "https://${var.domain_name}" : "http://${aws_lb.this.dns_name}"
}

output "blue_target_group_arn" {
  description = "First target group."
  value       = aws_lb_target_group.blue.arn
}

output "blue_target_group_arn_suffix" {
  description = "Used by CloudWatch alarms."
  value       = aws_lb_target_group.blue.arn_suffix
}

output "green_target_group_arn" {
  description = "Second target group."
  value       = aws_lb_target_group.green.arn
}

output "green_target_group_arn_suffix" {
  description = "Used by CloudWatch alarms."
  value       = aws_lb_target_group.green.arn_suffix
}

output "production_listener_rule_arn" {
  description = "ECS shifts real traffic through this rule."
  value       = aws_lb_listener_rule.production.arn
}

output "test_listener_rule_arn" {
  description = "ECS sends test traffic to the new version through this rule."
  value       = aws_lb_listener_rule.test.arn
}

output "test_url" {
  description = "Where you can try the new version before it goes live."
  value       = local.https ? "https://${var.domain_name}:${var.test_port}" : "http://${aws_lb.this.dns_name}:${var.test_port}"
}