variable "vpc_id" {
  description = "The VPC ID where the RDS instance will be deployed"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for the RDS instance"
  type        = list(string)
}

variable "tags" {
  description = "Tags to apply to the RDS instance and related resources"
  type        = map(string)
  default = {
    "Name"    = "Krishna-RDSInstance"
    "Creator" = "krishnapathak"
  }
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "krishna_db"
}

variable "db_username" {
  description = "Database master username"
  type        = string
  default     = "krishna"
}

variable "db_password" {
  description = "Database master password"
  type        = string
  sensitive   = true
  default     = "hellosaurav"
}

variable "db_port" {
  description = "Database port"
  type        = number
  default     = 5432
}

variable "public_subnet" {
  description = "public subnet for the EC2 instance"
  type        = string
}

variable "ecs_sg" {
  description = "Security group for ECS tasks"
  type        = any
}

variable "ecs_to_rds_role_arn" {
  description = "ARN of the IAM role that allows ECS tasks to access RDS"
  type        = string
}
