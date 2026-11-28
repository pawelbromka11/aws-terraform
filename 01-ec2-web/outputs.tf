output "url" {
  description = "Page address, available 1-3 minutes after apply"
  value       = "http://${aws_instance.web.public_ip}"
}

output "instance_id" {
  value = aws_instance.web.id
}
