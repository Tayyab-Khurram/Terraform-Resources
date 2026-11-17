variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-north-1"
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

# ---------- EC2 ----------
variable "ec2_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  description = "Existing EC2 key pair ka naam. Khali (null) chhoro, baad mein bharo."
  type        = string
  default     = null
}

variable "allowed_http_cidrs" {
  description = "CIDR blocks allowed to reach the web server on port 80"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "allowed_ssh_cidrs" {
  description = "CIDR blocks allowed to SSH (port 22)."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

# ---------- NodeGroup ----------
variable "nodegroup_instance_type" {
  type    = string
  default = "t3.medium"
}

variable "nodegroup_min_size" {
  type    = number
  default = 2
}

variable "nodegroup_desired_size" {
  type    = number
  default = 2
}

variable "nodegroup_max_size" {
  type    = number
  default = 3
}
