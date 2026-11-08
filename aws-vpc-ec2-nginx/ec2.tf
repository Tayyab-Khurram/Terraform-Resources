resource "aws_instance" "nginx_server" {
  ami                         = data.aws_ami.amazon_linux_2023.id # Latest Amazon Linux 2023 (see main.tf)
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public_market.id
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
    Name = "Nginx_Public_Server"
  }
}
