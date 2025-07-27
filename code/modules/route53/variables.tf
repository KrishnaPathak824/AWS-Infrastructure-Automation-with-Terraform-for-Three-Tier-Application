variable "domain_name" {
  description = "The domain name for the Route 53 record."
  type        = string
}

variable "zone_id" {
  description = "The ID of the Route 53 hosted zone."
  type        = string
}

variable "name" {
  description = "The name of the CloudFront distribution."
  type        = string
}

variable "hosted_zone_id" {
  description = "The ID of the Route 53 hosted zone."
  type        = string
}

variable "alb_domain_name" {
  description = "The domain name of the Application Load Balancer."
  type        = string
}

variable "alb_zone_id" {
  description = "The zone ID of the Application Load Balancer."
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
