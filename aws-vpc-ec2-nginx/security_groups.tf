resource "aws_security_group" "nginx_guard" {
  vpc_id = aws_vpc.my_colony.id

  ingress {
    description = "Allow HTTP traffic from anywhere in the world"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # 0.0.0.0/0 ka matlab poori duniya se koi bhi aaye tu aanay do
  }

  egress {
    description = "Allow all outbound traffic from the server to the internet"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"          # -1 ka matlab sub kuch allow hai baahar jaane ke liye
    cidr_blocks = ["0.0.0.0/0"] # Server internet se packages download kar sake
  }

  tags = {
    Name = "Nginx-Guard"
  }
}
