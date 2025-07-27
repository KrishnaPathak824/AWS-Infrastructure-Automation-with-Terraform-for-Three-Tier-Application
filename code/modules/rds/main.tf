resource "aws_db_subnet_group" "db_subnet_group" {
  name        = "main"
  subnet_ids  = var.subnet_ids
  description = "Main subnet group for RDS instance"
  tags        = var.tags
}
resource "aws_security_group" "db_security_group" {
  name        = "db_security_group"
  description = "Security group for RDS instance"
  vpc_id      = var.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "db_ingress_rule" {
  security_group_id = aws_security_group.db_security_group.id
  ip_protocol       = "tcp"
  from_port         = 5432
  to_port           = 5432

  referenced_security_group_id = var.ecs_sg
  description                  = "Allow inbound traffic on port 5432 for PostgreSQL"
}

resource "aws_vpc_security_group_egress_rule" "db_outbound" {
  security_group_id = aws_security_group.db_security_group.id
  description       = "Allow all outbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_secretsmanager_secret" "secretsmanager_secret" {
  name        = "krishna_db_password"
  description = "Secret for RDS database password"
  tags        = var.tags
}

resource "aws_secretsmanager_secret_version" "secretsmanager_secret_version" {
  secret_id = aws_secretsmanager_secret.secretsmanager_secret.id
  secret_string = jsonencode({
    username = var.db_username,
    password = var.db_password
  })
}

resource "aws_db_instance" "db_instance" {
  identifier = "krishana-rds-instance"

  db_name        = var.db_name
  port           = var.db_port
  username       = jsondecode(aws_secretsmanager_secret_version.secretsmanager_secret_version.secret_string).username
  password       = jsondecode(aws_secretsmanager_secret_version.secretsmanager_secret_version.secret_string).password
  engine         = "postgres"
  engine_version = "17.5"

  allocated_storage = 20
  storage_type      = "gp2"
  storage_encrypted = true
  kms_key_id        = aws_kms_key.kms_key.arn

  vpc_security_group_ids     = [aws_security_group.db_security_group.id]
  db_subnet_group_name       = aws_db_subnet_group.db_subnet_group.name
  publicly_accessible        = false
  multi_az                   = false
  auto_minor_version_upgrade = false
  backup_retention_period    = 0

  parameter_group_name = aws_db_parameter_group.default.name

  instance_class = "db.t3.micro"

  deletion_protection = false
  skip_final_snapshot = true

  tags = var.tags
}
