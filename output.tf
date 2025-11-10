output "public_ip" {
  description = "Public IP address of the Apache server"
  value       = aws_instance.apache_server.public_ip
}

output "private_ip" {
  description = "Private IP address of the Apache server"
  value       = aws_instance.apache_server.private_ip
}

output "instance_id" {
  description = "The ID of the Apache EC2 instance"
  value       = aws_instance.apache_server.id
}
