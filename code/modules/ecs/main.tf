resource "aws_security_group" "ecs_security_group" {
  name        = var.security_group_name
  description = "Security group for ECS tasks"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3001
    to_port     = 3001
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_ecs_cluster" "ecs_cluster" {
  name = var.cluster_name
  tags = {
    Name    = var.cluster_name
    Creator = var.creator
  }
}

resource "aws_ecs_cluster_capacity_providers" "ecs_cluster_capacity_providers" {
  cluster_name       = aws_ecs_cluster.ecs_cluster.name
  capacity_providers = ["FARGATE"]

  default_capacity_provider_strategy {
    base              = 1
    capacity_provider = "FARGATE"
  }
}

resource "aws_lb" "lb" {
  name               = var.lb_name
  load_balancer_type = "application"
  security_groups    = [aws_security_group.ecs_security_group.id]
  subnets            = var.subnet_ids

  enable_deletion_protection = false

  tags = {
    Name    = var.lb_name
    Creator = var.creator
  }
}

resource "aws_lb_listener" "frontend_listener" {
  load_balancer_arn = aws_lb.lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "redirect"
    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.lb.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = var.certificate_arn

  default_action {
    type = "fixed-response"
    fixed_response {
      content_type = "text/plain"
      message_body = "404 Not Found"
      status_code  = "404"
    }
  }
}

resource "aws_lb_target_group" "target_group_be1" {
  name        = "${var.target_group_name}-be1"
  port        = var.backend1_port
  protocol    = "HTTP"
  target_type = "ip"
  vpc_id      = var.vpc_id

  health_check {
    path                = "/health"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
}

resource "aws_lb_target_group" "target_group_be2" {
  name        = "${var.target_group_name}-be2"
  port        = var.backend2_port
  protocol    = "HTTP"
  target_type = "ip"
  vpc_id      = var.vpc_id

  health_check {
    path                = "/health"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
}

resource "aws_lb_listener_rule" "service_1_rule" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 10

  condition {
    host_header {
      values = ["${var.backend1_subdomain}.${var.domain_name}"]
    }
  }

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.target_group_be1.arn
  }
}

resource "aws_lb_listener_rule" "service_2_rule" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 20

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.target_group_be2.arn
  }

  condition {
    host_header {
      values = ["${var.backend2_subdomain}.${var.domain_name}"]
    }
  }
}


resource "aws_iam_role" "ecs_task_execution_role" {
  name = "krishna-ecs-exec-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect    = "Allow",
      Principal = { Service = "ecs-tasks.amazonaws.com" },
      Action    = "sts:AssumeRole"
    }]
  })

}

resource "aws_iam_role_policy_attachment" "ecs_exec_attach" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

resource "aws_iam_role" "ecs_task_role" {
  name = "ecs-task-role-krishna"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
        Effect = "Allow"
      },
    ]
  })
}

resource "aws_iam_policy" "ecs_task_ssm_access" {
  name        = "ecs-task-ssm-access"
  description = "Policy for ECS task to access SSM"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "ssmmessages:CreateControlChannel",
          "ssmmessages:CreateDataChannel",
          "ssmmessages:OpenControlChannel",
          "ssmmessages:OpenDataChannel",
        ],
        Resource = "*"
      },
      {
        {
          Effect    = "Allow"
        Action    = [
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogStreams"
        ]
        Resource  = "arn:aws:logs:us-east-1:*:log-group:/aws/ecs/*"
      }
      }
      {
        Effect   = "Allow"
        Action   = ["secretsmanager:GetSecretValue"]
        Resource = var.secretsmanager_secret
      },
      {
        Effect = "Allow"
        Action = [
          "rds:DescribeDBInstances",
          "rds:Connect"
        ]
        Resource = var.db_instance_arn
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "ecs_task_secret_policy" {
  role       = aws_iam_role.ecs_task_role.name
  policy_arn = aws_iam_policy.ecs_task_ssm_access.arn
}

resource "aws_ecs_task_definition" "ecs_task_definition_be1" {
  family                   = "${var.task_definition_name}-be1"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = aws_iam_role.ecs_task_execution_role.arn
  task_role_arn            = aws_iam_role.ecs_task_role.arn
  container_definitions = jsonencode([
    {
      name      = "backend1"
      image     = var.backend1_image
      essential = true
      portMappings = [
        {
          containerPort = var.backend1_port
          protocol      = "tcp"
        }
      ]
      environment = var.backend1_env_vars
      logConfiguration {
      logDriver = "awslogs"
      options = {
        "awslogs-group"         = var.logs_name
        "awslogs-stream-prefix" = "ecs"
        "awslogs-region"        = "us-east-1"
      }
    }
    }
  ])
}

resource "aws_ecs_task_definition" "ecs_task_definition_be2" {
  family                   = "${var.task_definition_name}-be2"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = aws_iam_role.ecs_task_execution_role.arn
  task_role_arn            = aws_iam_role.ecs_task_role.arn
  container_definitions = jsonencode([
    {
      name      = "backend2"
      image     = var.backend2_image
      essential = true
      portMappings = [
        {
          containerPort = var.backend2_port
          protocol      = "tcp"
        }
      ]
      environment = var.backend2_env_vars
      logConfiguration {
      logDriver = "awslogs"
      options = {
        "awslogs-group"         = var.logs_name
        "awslogs-stream-prefix" = "ecs"
        "awslogs-region"        = "us-east-1"
      }
    }
    }
  ])
}

resource "aws_ecs_service" "ecs_service_be1" {
  name                   = "${var.service_name}-be1"
  cluster                = aws_ecs_cluster.ecs_cluster.id
  launch_type            = "FARGATE"
  enable_execute_command = true

  load_balancer {
    target_group_arn = aws_lb_target_group.target_group_be1.arn
    container_name   = "backend1"
    container_port   = 3000
  }

  task_definition = aws_ecs_task_definition.ecs_task_definition_be1.arn
  desired_count   = var.desired_count

  network_configuration {
    subnets          = var.subnet_ids
    security_groups  = [aws_security_group.ecs_security_group.id]
    assign_public_ip = "true"
  }

  tags = {
    Name    = var.service_name
    Creator = var.creator
  }
}

resource "aws_ecs_service" "ecs_service_be2" {
  name                   = "${var.service_name}-be2"
  cluster                = aws_ecs_cluster.ecs_cluster.id
  launch_type            = "FARGATE"
  enable_execute_command = true

  load_balancer {
    target_group_arn = aws_lb_target_group.target_group_be2.arn
    container_name   = "backend2"
    container_port   = 3001
  }

  task_definition = aws_ecs_task_definition.ecs_task_definition_be2.arn
  desired_count   = var.desired_count

  network_configuration {
    subnets          = var.subnet_ids
    security_groups  = [aws_security_group.ecs_security_group.id]
    assign_public_ip = "true"
  }

  tags = {
    Name    = var.service_name
    Creator = var.creator
  }
}
