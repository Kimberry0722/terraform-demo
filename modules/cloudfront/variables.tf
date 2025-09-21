variable "bucket_domain_name" {
  type        = string
  description = "S3 bucket domain name for CloudFront origin"
}

variable "oac_id" {
  type        = string
  description = "CloudFront Origin Access Control ID"
}

variable "nlb_dns_name" {
  type        = string
  description = "NLB DNS Name"
}

variable "tags" {
  type        = map(string)
  description = "Common tags to apply to resources"
  default     = {}
}


