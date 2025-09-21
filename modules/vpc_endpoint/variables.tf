variable "prefix" {
  description = "Prefix to be used for naming resources"
  type        = string
}

variable "region" {
  description = "AWS region for VPC endpoints"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC where endpoints will be created"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs where interface endpoints should be placed"
  type        = list(string)
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC, used to allow ingress traffic into the VPC Endpoint SG"
  type        = string
}

variable "tags" {
  description = "Common tags to apply to resources"
  type        = map(string)
  default     = {}
}
