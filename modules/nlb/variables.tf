variable "prefix" {
  type        = string
  description = "Prefix for resource names"
}

variable "key_name" {
  type = string
  default = "dev-main-key"
}

variable "app_instance_type" {
  description = "EC2 instance type for app servers"
  type        = string
  default     = "t3.micro"
}

variable "app_sg_id" {
  description = "Security Group ID for app servers"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for NLB"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs for ASG"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "tags" {
  type        = map(string)
  description = "Common tags to apply to resources"
  default     = {}
}
