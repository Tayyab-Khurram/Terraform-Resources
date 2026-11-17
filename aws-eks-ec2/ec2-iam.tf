resource "aws_iam_role" "ec2" {
  name = "${var.cluster_name}_ec2_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_policy" "ec2_eks_access" {
  name        = "${var.cluster_name}_ec2_eks_access"
  description = "EC2 se EKS cluster dekhne aur access karne ke liye"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "eks:DescribeCluster",
        "eks:ListClusters",
        "eks:DescribeNodegroup",
        "eks:ListNodegroups",
        "eks:ListUpdates",
        "eks:AccessKubernetesApi"
      ]
      Resource = "*"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ec2_eks_access" {
  role       = aws_iam_role.ec2.name
  policy_arn = aws_iam_policy.ec2_eks_access.arn
}

resource "aws_iam_instance_profile" "ec2" {
  name = "${var.cluster_name}_ec2_profile"
  role = aws_iam_role.ec2.name
}

resource "aws_eks_access_entry" "ec2" {
  cluster_name  = aws_eks_cluster.main.name
  principal_arn = aws_iam_role.ec2.arn
  type          = "STANDARD"
}

resource "aws_eks_access_policy_association" "ec2" {
  cluster_name  = aws_eks_cluster.main.name
  principal_arn = aws_iam_role.ec2.arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }

  depends_on = [aws_eks_access_entry.ec2]
}