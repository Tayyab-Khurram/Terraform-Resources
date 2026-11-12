variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "cluster_name" {
  description = "My EKS cluster's name"
  type        = string
  default     = "prod_cluster"
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.37"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "subnet_cidrs" {
  description = "We have 2 subnets (2 alag AZ), We need at least 2 for EKS"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}
