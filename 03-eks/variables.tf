variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "project" {
  description = "Cluster name and resource prefix"
  type        = string
  default     = "demo-eks"
}

variable "vpc_cidr" {
  description = "VPC address range"
  type        = string
  default     = "10.30.0.0/16"
}

variable "kubernetes_version" {
  description = "Kubernetes version (keep within standard support)"
  type        = string
  default     = "1.35"
}

variable "node_instance_type" {
  description = "Worker node instance type"
  type        = string
  default     = "t3.small"
}

variable "node_count" {
  description = "Number of worker nodes"
  type        = number
  default     = 2
}

variable "api_allowed_cidrs" {
  description = "CIDR blocks allowed to reach the cluster API; restrict in terraform.tfvars"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
