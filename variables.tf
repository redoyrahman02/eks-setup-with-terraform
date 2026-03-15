variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "azs" {
  description = "Availability Zones"
  type        = list(string)
  default     = ["ap-southeast-1a", "ap-southeast-1b"]
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "enosis-cluster"
}

variable "eks_version" {
  description = "EKS cluster version"
  type        = string
  default     = "1.34"
}
