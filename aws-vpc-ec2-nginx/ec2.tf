# Creating an EC2 instance in the public subnet
resource "aws_instance" "nginx-server" {
  ami                         = "ami-01e082ac2f79f3918" # Amazon Linux 2023 kernel 6.18
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public-market.id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.nginx_guard.id]
  user_data_replace_on_change = true

  user_data = <<-EOF
#!/bin/bash 
yum install -y nginx
systemctl start nginx
systemctl enable nginx
echo '${base64encode(file("${path.module}/local.html"))}' | base64 -d > /usr/share/nginx/html/index.html
EOF

  tags = {
    Name = "Nginx-Public-Server"
  }
}
