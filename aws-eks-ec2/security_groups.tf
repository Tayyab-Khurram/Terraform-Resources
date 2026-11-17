resource "aws_security_group" "ec2" {
  name        = "${var.cluster_name}_ec2_sg"
  description = "EC2 instance security group"
  vpc_id      = aws_vpc.main.id

  # Outbound hamesha khula (package install, AWS API, kubectl ke liye zaroori)
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP traffic"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = var.allowed_http_cidrs # default 0.0.0.0/0: anyone on the internet can reach port 80
  }

  # SSH sirf tab khulta hai jab allowed_ssh_cidrs mein koi IP ho
  dynamic "ingress" {
    for_each = length(var.allowed_ssh_cidrs) > 0 ? [1] : []
    content {
      description = "Allow SSH traffic"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = var.allowed_ssh_cidrs
    }
  }

  tags = { Name = "${var.cluster_name}_ec2_sg" }
}
