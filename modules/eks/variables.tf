
variable "region" {
  description = "Region for deploying resources"
  type        = string
}

variable "subnets_ids" {
  description = "Subnets ids"
  type        = list(string)
}

variable "eks_version" {
  description = "EKS version"
  type        = string
  default     = "1.31"
}

variable "resource_tags" {
  description = "Tags for this project resources"
  type        = map(string)
}

variable "eks_admin_user_name" {
  description = "IAM user name for EKS cluster admin access"
  type        = string
}

# ---------------------------------------------------------------------------
# Node Group Variables
# ---------------------------------------------------------------------------

variable "node_instance_types" {
  description = "List of EC2 instance types for the managed node group"
  type        = list(string)
  default     = ["t3.micro"]
}

variable "node_capacity_type" {
  description = "Capacity type for the managed node group: ON_DEMAND or SPOT"
  type        = string
  default     = "ON_DEMAND"

  validation {
    condition     = contains(["ON_DEMAND", "SPOT"], var.node_capacity_type)
    error_message = "node_capacity_type must be ON_DEMAND or SPOT."
  }
}

variable "node_desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "node_min_size" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 3
}

variable "node_disk_size" {
  description = "Disk size in GiB for each node group worker node"
  type        = number
  default     = 20
}
