output "ecs_security_group_id" {
  description = "ID of the ECS security group"
  value       = aws_security_group.ecs_security_group.id
}

output "ecs_sg_id" {
  description = "Security group ID for the ECS tasks"
  value       = aws_security_group.ecs_security_group.id
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.lb.dns_name
}

output "alb_zone_id" {
  value = aws_lb.lb.zone_id
}

output "ecs_task_role_arn" {
  description = "ARN of the ECS task role"
  value       = aws_iam_role.ecs_task_role.arn
}
