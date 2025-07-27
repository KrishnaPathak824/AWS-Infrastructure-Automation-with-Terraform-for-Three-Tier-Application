output "domain_name" {
  value       = aws_cloudfront_distribution.static_distribution.domain_name
  description = "The name of the CloudFront distribution."
}

output "zone_id" {
  value       = aws_cloudfront_distribution.static_distribution.hosted_zone_id
  description = "The ID of the Route 53 hosted zone."
}

output "origin_access_arn" {
  value       = aws_cloudfront_origin_access_identity.origin_access_identity.iam_arn
  description = "The ARN of the CloudFront origin access identity."
}
