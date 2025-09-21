variable "public_subnets" {
  description = "Map of public subnets per availability zone"
  type        = map(string)
}

variable "public_subnet_ids_map" {
  description = "Map of public subnet ids per availability zone"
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
