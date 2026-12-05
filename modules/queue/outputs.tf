output "dlq_arn" {
  description = "ARN of the dead-letter queue."
  value       = aws_sqs_queue.dlq.arn
}

output "queue_arn" {
  description = "ARN of the main queue, used for the app's permissions."
  value       = aws_sqs_queue.main.arn
}

output "queue_url" {
  description = "URL the app sends messages to."
  value       = aws_sqs_queue.main.url
}

output "queue_name" {
  description = "Name of the main queue."
  value       = aws_sqs_queue.main.name
}