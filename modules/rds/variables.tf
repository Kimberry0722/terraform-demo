variable "vpc_id" {
  type        = string
  description = "ID of the VPC"
}

variable "ingress_security_group_ids" {
  type        = list(string)
  description = "List of security group IDs allowed to access the database"
  default     = []
}

variable "db_subnet_group_subnet_ids" {
  type        = list(string)
  description = "List of subnet IDs for DB subnet group"
}

variable "db_username" {
  description = "Master DB username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Master DB password"
  type        = string
  sensitive   = true
}

variable "prefix" {
  type        = string
  description = "Prefix for resource names"
}

variable "tags" {
  type        = map(string)
  description = "Common tags to apply to resources"
  default     = {}
}



