data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_instance" "main" {
  ami                    = data.aws_ssm_parameter.al2023.value
  instance_type          = var.ec2_instance_type
  subnet_id              = aws_subnet.public[0].id
  vpc_security_group_ids = [aws_security_group.ec2.id]
  iam_instance_profile   = aws_iam_instance_profile.ec2.name

  key_name = var.key_name

  user_data_replace_on_change = true

  user_data = <<-EOF
    #!/bin/bash
    set -euxo pipefail

    dnf update -y
    dnf install -y unzip git

    if ! command -v aws >/dev/null 2>&1; then
      curl -sL "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o /tmp/awscliv2.zip
      unzip -q /tmp/awscliv2.zip -d /tmp
      /tmp/aws/install
    fi

    KVER=$(curl -sL https://dl.k8s.io/release/stable-${var.kubernetes_version}.txt)
    curl -sL "https://dl.k8s.io/release/$KVER/bin/linux/amd64/kubectl" -o /usr/local/bin/kubectl
    chmod +x /usr/local/bin/kubectl

    sudo -u ec2-user aws eks update-kubeconfig \
      --region ${var.region} \
      --name ${var.cluster_name}

    aws --version
    kubectl version --client
  EOF

  metadata_options {
    http_tokens = "required" # IMDSv2
  }

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  # AWS naya AMI publish kare to EC2 apne aap delete+recreate na ho
  lifecycle {
    ignore_changes = [ami]
  }

  depends_on = [aws_eks_access_policy_association.ec2]

  tags = { Name = "${var.cluster_name}_ec2" }
}
