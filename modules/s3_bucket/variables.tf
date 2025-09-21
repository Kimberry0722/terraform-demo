variable "bucket_name" {
  type        = string
  description = "S3 bucket name for CloudFront origin"
}

variable "tags" {
  type        = map(string)
  description = "Common tags to apply to resources"
  default     = {}
}

variable "cloudfront_distribution_arn" {
  type        = string
  description = "ARN of the CloudFront distribution allowed to access the bucket"
}


