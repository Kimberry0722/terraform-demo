variable "vpc_id" {
  type        = string
  description = "VPC ID"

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
