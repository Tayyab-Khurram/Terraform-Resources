resource "aws_security_group" "nginx_guard" {
  vpc_id = aws_vpc.my_colony.id

  ingress {
    description = "Allow HTTP traffic"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = var.allowed_http_cidrs # default 0.0.0.0/0: anyone on the internet can reach port 80
  }

  egress {
    description = "Allow all outbound traffic from the server to the internet"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"                   # -1 means all protocols are allowed outbound
    cidr_blocks = var.allowed_http_cidrs # Lets the server download packages from the internet
  }

  tags = {
    Name = "Nginx_Guard"
  }
}
