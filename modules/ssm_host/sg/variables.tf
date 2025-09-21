variable "sg_name" {
  type        = string
  description = "Name of the security group"
  default     = "ssm-host-sg"
}

variable "vpc_id" {
  type        = string
  description = "ID of the VPC"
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
