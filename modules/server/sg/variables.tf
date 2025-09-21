variable "sg_name" {
  type        = string
  description = "Name of the security group"
  default     = "server_sg"
}

variable "vpc_id" {
  type        = string
  description = "ID of the VPC"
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

variable "egress_cidr_blocks" {
  type        = list(string)
  description = "List of CIDR blocks allowed for outbound traffic"
  default     = ["0.0.0.0/0"]
}

variable "tags" {
  type        = map(string)
  description = "Common tags to apply to resources"
  default     = {}
}
