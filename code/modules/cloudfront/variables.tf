variable "alias_name" {
  description = "The alias name for the CloudFront distribution."
  type        = string
}

variable "acm_certificate_arn" {
  description = "The ARN of the ACM certificate for the CloudFront distribution."
  type        = string
}

variable "creator" {
  description = "The creator of the CloudFront distribution."
  type        = string
}

variable "bucket_name" {
  description = "The name of the S3 bucket to use with the CloudFront distribution."
  type        = string
}

variable "bucket_regional_domain_name" {
  description = "The regional domain name of the S3 bucket."
  type        = string
}
