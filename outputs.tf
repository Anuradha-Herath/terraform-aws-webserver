# Output the public IP address of the EC2 instance
output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.webserver.public_ip
}

# Output the public DNS of the EC2 instance
output "instance_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.webserver.public_dns
}

# Output the website URL
output "website_url" {
  description = "URL to access the website"
  value       = "http://${aws_instance.webserver.public_ip}"
}

# Output the instance ID
output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.webserver.id
}
