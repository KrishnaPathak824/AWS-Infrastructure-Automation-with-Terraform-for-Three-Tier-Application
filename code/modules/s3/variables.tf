variable "bucket_name" {
  description = "The name of the S3 bucket to create."
  type        = string
}

variable "creator" {
  description = "The creator of the S3 bucket."
  type        = string
  default     = "Krishna"
}

variable "cloudfront_origin_access_identity_arn" {
  description = "The ARN of the CloudFront origin access identity."
  type        = string
}
