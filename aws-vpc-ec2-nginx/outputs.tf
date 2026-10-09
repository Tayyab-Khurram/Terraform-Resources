# Outputs section

output "vpc_id" {
  description = "Aap ki nai housing society ki ID"
  value       = aws_vpc.my_colony.id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = aws_subnet.public-market.id
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = aws_subnet.private_residence.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.nginx-server.public_ip
}

output "instance_url" {
  description = "URL to access the Nginx server"
  value       = "http://${aws_instance.nginx-server.public_ip}"
}
