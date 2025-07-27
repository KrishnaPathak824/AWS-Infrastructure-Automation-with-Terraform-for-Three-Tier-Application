
output "rds_endpoint" {
  description = "Endpoint of the RDS instance"
  value       = aws_db_instance.db_instance.endpoint
}

output "secretsmanager_secret" {
  description = "Secrets Manager secret for the RDS instance"
  value       = aws_secretsmanager_secret.secretsmanager_secret.arn
}

output "db_instance_arn" {
  description = "ARN of the RDS DB instance"
  value       = aws_db_instance.db_instance.arn
}

