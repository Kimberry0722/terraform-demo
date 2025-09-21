variable "cidr" {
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

variable "nat_gateway_ids_map" {
  description = "Map of NAT Gateway ids per availability zone"
  type        = map(string)
}

variable "tags" {
  type        = map(string)
  description = "Common tags to apply to resources"
  default     = {}
}

variable "prefix" {
  type        = string
  description = "Prefix for resource names"
}
