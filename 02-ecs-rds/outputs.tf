output "url" {
  description = "Application address, available a few minutes after apply"
  value       = "http://${aws_lb.this.dns_name}"
}

output "log_group" {
  description = "CloudWatch log group of the container"
  value       = aws_cloudwatch_log_group.app.name
}

output "db_endpoint" {
  description = "Database address, reachable from the VPC only"
  value       = aws_db_instance.this.address
}
