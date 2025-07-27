variable "vpc_id" {
  description = "VPC ID where the ECS cluster will be created"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for the ECS cluster"
  type        = list(string)
}

variable "creator" {
  description = "Creator of the ECS resources"
  type        = string
}

variable "alias_name" {
  description = "The alias name for the CloudFront distribution."
  type        = string
}

variable "acm_certificate_arn" {
  description = "The ARN of the ACM certificate for the CloudFront distribution."
  type        = string
}

variable "domain_name" {
  description = "The domain name for the Route 53 record."
  type        = string
}

variable "bucket_name" {
  description = "The name of the S3 bucket to create."
  type        = string
}

variable "public_subnet" {
  description = "Public subnet for the RDS instance"
  type        = string
}

variable "backend1_subdomain" {
  description = "Subdomain for the first backend service"
  type        = string
}

variable "backend2_subdomain" {
  description = "Subdomain for the second backend service"
  type        = string
}

