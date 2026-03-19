# Get the latest Ubuntu 24.04 (Noble) EKS-optimized AMI for the specified EKS version
data "aws_ami" "ubuntu_eks" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu-eks/k8s_${var.eks_version}/images/hvm-ssd*/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Get the IAM user details by name
data "aws_iam_user" "admin_user" {
  user_name = var.eks_admin_user_name
}
