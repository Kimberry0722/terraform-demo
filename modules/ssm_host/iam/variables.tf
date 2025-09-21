variable "iam_role_name" {
  type        = string
  description = "Name of the IAM role for the EC2 instance"
  default     = "ssm-role"
}

variable "instance_profile_name" {
  type        = string
  description = "Name of the IAM instance profile"
  default     = "ssm-profile"
}

variable "tags" {
  type        = map(string)
  description = "Common tags to apply to resources"
  default     = {}
}
