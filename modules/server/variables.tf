variable "prefix" {
  type        = string
  description = "Prefix for resource names"
}

variable "tags" {
  type        = map(string)
  description = "Common tags to apply to resources"
  default     = {}
}

variable "vpc_id" {
  type        = string
  description = "ID of the VPC"
}

variable "subnet_id" {
  type        = string
  description = "Specific subnet id"
}

variable "ssh_allowed_sg_ids" {
  type        = list(string)
  description = "List of SG IDs allowed to SSH (port 22) into this instance"
  default     = []
}

variable "http_allowed_cidr_blocks" {
  description = "List of CIDR blocks allowed to access HTTP (80)"
  type        = list(string)
  default     = []
}


