output "address" {
  description = "Hostname the app connects to."
  value       = aws_db_instance.this.address
}

output "db_name" {
  description = "Name of the database."
  value       = aws_db_instance.this.db_name
}

output "master_user_secret_arn" {
  description = "Secrets Manager secret that holds the admin password."
  value       = aws_db_instance.this.master_user_secret[0].secret_arn
}

output "port" {
  description = "Database port."
  value       = aws_db_instance.this.port
}

output "security_group_id" {
  description = "The app's service adds an inbound rule to this group."
  value       = aws_security_group.db.id
}

output "username" {
  description = "Admin username."
  value       = aws_db_instance.this.username
}