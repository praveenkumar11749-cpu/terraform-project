variable "project_name" {
  description = "Prefix used to name EC2 resources."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the EC2 instance will be launched."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the EC2 security group."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
}

variable "key_name" {
  description = "Existing EC2 key pair name; null is used when empty."
  type        = string
  default     = ""
}

variable "ssh_allowed_cidr" {
  description = "Trusted source CIDR for SSH. Empty disables SSH ingress."
  type        = string
  default     = ""
}
