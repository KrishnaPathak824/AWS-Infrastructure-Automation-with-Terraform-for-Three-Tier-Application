resource "aws_db_parameter_group" "default" {
  name        = "postgresql-krishna-parameter"
  description = "Parameter group for PostgreSQL with custom settings"
  family      = "postgres17"

  tags = var.tags
}

