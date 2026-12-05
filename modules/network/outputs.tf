output "private_subnet_ids" {
  description = "Subnets for the app containers and the database."
  value       = aws_subnet.private[*].id
}

output "public_subnet_ids" {
  description = "Subnets for the load balancer."
  value       = aws_subnet.public[*].id
}

output "vpc_id" {
  description = "The VPC ID."
  value       = aws_vpc.this.id
}