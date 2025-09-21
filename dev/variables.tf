variable "env" {
  type        = string
  description = "Environment name"
}

variable "project" {
  type        = string
  description = "Project name"
}

variable "owner" {
  type        = string
  description = "Owner name"
}

variable "region" {
  type        = string
  description = "Region name"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
}

variable "public_subnets" {
  description = "Map of public subnets per availability zone"
  type        = map(string)
}

variable "private_subnets" {
  description = "Map of private subnets per availability zone"
  type        = map(string)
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