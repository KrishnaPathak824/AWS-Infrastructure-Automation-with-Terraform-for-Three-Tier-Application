# Assignment:

### 1.

- Create ECR
- ECR must be encrypted with your own KMS Key.
- Upload your Docker image(frontend,backend).
- Show the image scanned result.
- Also configure Life Cycle policy to delete untagged ECR Images older than 1 month.

**_Answer:_**

- **_ECR is a container registry service provided by AWS that allows us to store, manage, and deploy Docker container images._**

- Navigate to the ECR service in the AWS console.

![alt text](materials/image.png)

- Create a new proivate repository for `krishna/frontend` and used the custom managed KMS key i had created for encryption.

![alt text](materials/image-1.png)

- I selected the KMS key I had created in previous assignment for encryption.

![alt text](materials/image-2.png)

- Enabled the image scanning feature to scan images for vulnerabilities when pushed to the repository.

![alt text](materials/image-3.png)

- The push command for the image is provided by the AWS console after creating the repository.

![alt text](materials/image-4.png)

- I pushed the Docker image to the ECR repository using the provided command.

![alt text](materials/image-5.png)

- The image was successfully pushed to the ECR repository.

![alt text](materials/image-6.png)

- The image scanning result shows that the image is free from vulnerabilities.

![alt text](materials/image-7.png)

- Created a lifecycle policy to delete untagged images older than 1 month.

![alt text](materials/image-19.png)

- The lifecycle policy was successfully created.

![alt text](materials/image-20.png)

- Similarly created another repository for `krishna/backend1` and used the same KMS key for encryption.

![alt text](materials/image-10.png)

- And also enabled the image scanning feature during push.

![alt text](materials/image-12.png)

- The push command for the backend1 image to the ECR repository was done to push the Docker image.

![alt text](materials/image-14.png)

- The image was successfully pushed to the ECR repository.

![alt text](materials/image-13.png)

- The image scanning result shows that the backend1 image is also free from vulnerabilities.

![alt text](materials/image-15.png)

- The lifecycle policy for the backend1 repository was also created to delete untagged images older than 1 month.

![alt text](materials/image-21.png)

![alt text](materials/image-22.png)

- The backend2 was also created with the same steps as backend1 and the image was pushed successfully.

- The image scan showed no vulnerabilities.

![alt text](materials/image-18.png)

---

### 2.

- Deploy your frontend application and backend application in ECS using EC2 launch type
- Use Images from ECR
- Network Mode: awsvpc
- Use Service Connect to connect your frontend to backend
- Browse your Frontend with endpoint frontend.<yourname>.devsec………….
- (should direct http to https)

**_Answer:_**

1. **_Created a new ECS cluster without any infrastructure._**

![alt text](materials/image-23.png)

![alt text](materials/image-24.png)

2. **_Previously made launch template was updated to include the new cluster to the ecs configuration._**

![alt text](materials/image-25.png)

3. **_The existing ASG was also updated to use the new launch template._**

![alt text](materials/image-26.png)

4. **_Then the Capacity provider was created for the ECS cluster._**

![alt text](materials/image-27.png)

- The capacity was created with the ASG that was updated with the new launch template.

![alt text](materials/image-28.png)

- The capacity provider was successfully created.

![alt text](materials/image-29.png)

- The capacity provider was attached to the ECS cluster.

![alt text](materials/image-30.png)

5. **_The task definition for the frontend service was created._**

![alt text](materials/image-31.png)

- The task definition was created with network mode set to `awsvpc` and the CPU set to 1 and memory set to 3 GB.

- But I later changed the CPU to .2 vCPU and memory to 512 MB.

![alt text](materials/image-34.png)

- Added the ECR image of frontend for the frontend container and set the container port to 80.

![alt text](materials/image-33.png)

- The task definition was successfully created.

![alt text](materials/image-35.png)

6. **_The task definition for the backend was created._**

- Created the task definition with network mode set to `awsvpc` and the CPU set to 1 and memory set to 3 GB.

- Later changed the CPU to .25 vCPU and memory to 512 MB as the task were going in provisioning state due to high CPU and memory allocation.

![alt text](materials/image-36.png)

- Created two containers for the backend service:

- Added the ECR image of backend1 for the backend1 container and set the container port to 3000.

![alt text](materials/image-37.png)

- Added the ECR image of backend2 for the backend2 container and set the container port to 3001.

![alt text](materials/image-38.png)

- The task definition was successfully created.

![alt text](materials/image-39.png)

7. **_The ECS service for the frontend was created._**

- The service was created with the frontend task definition `krishna-frontend-taskdefinition`.

![alt text](materials/image-40.png)

- The capacity provider strategy was used to select the capacity provider created earlier.

![alt text](materials/image-41.png)

- Added the vpc that was created by our group the public subnets were selected. The security group was also selected that allows inbound traffic on port 80, 443,3000 and 3001.

![alt text](materials/image-45.png)

8. **_The namespace was created for the frontend and backend services._**

- The name space was created with instance discovery as API calls and DNS queries in VPCs which allows the frontend service to discover the backend services in the VPC.

![alt text](materials/image-46.png)

- The namespace was successfully created.

![alt text](materials/image-47.png)

- The service connect was enabled for the frontend service to connect to the backend service. The namespace created was selected.

- The service connect configuration for frontend was set to Client side only as the frontend service

![alt text](materials/image-44.png)

- The service was successfully created.

![alt text](materials/image-48.png)

- The task was successfully running.

![alt text](materials/image-49.png)

9. **_The ECS service for the backend was created._**

The backend service was created similarly to the frontend service.

- The service was created with the backend task definition `krishna-backend-task`.

![alt text](materials/image-51.png)

- The capacity provider strategy was used to select the capacity provider created earlier.

![alt text](materials/image-52.png)

![alt text](materials/image-53.png)

- The client and server service connect configuration was as the backend

![alt text](materials/image-54.png)

- The service connect port alias was created for the both backend containers to allow the frontend service to connect to the backend services.

![alt text](materials/image-55.png)

- The service was successfully created.

![alt text](materials/image-56.png)

- The task definition defined in the service was successfully running.

![alt text](materials/image-57.png)

8. **_The ALB was created for the frontend service._**

- Navigated to Load Balancers in the AWS console and created a new Application Load Balancer.

![alt text](materials/image-58.png)

- Chose the application load balancer which is used to route traffic to the frontend service.

![alt text](materials/image-59.png)

- The load balancer was created with internet facing as the frontend service needs to be accessible from the internet.

![alt text](materials/image-60.png)

- The vpc that was created by our group was selected and the public subnets were selected and the existing security group.

![alt text](materials/image-61.png)

![alt text](materials/image-62.png)

9. **_The target group was created for the load balancer to route traffic to the frontend service._**

- The target group was created with the target type as IP.

![alt text](materials/image-63.png)

- The protocol was set to HTTP and the port was set to 80.

![alt text](materials/image-64.png)

- The health check path was set to `/` to check the health of the frontend service.

![alt text](materials/image-65.png)

![alt text](materials/image-66.png)

- The IP address was not given as the IP address is automatically assigned by the ECS service because the network mode is set to `awsvpc`.

![alt text](materials/image-67.png)

- The listeners are added to the load balancer to route traffic to the target group.

- The listener for HTTP and HTTPS was created which targets the target group created earlier.

![alt text](materials/image-68.png)

- The SSL certificate was selected for the HTTPS listener from the ACM. Selected the certificate that was created in the previous assignment.

![alt text](materials/image-69.png)

- The load balancer was successfully created.

![alt text](materials/image-70.png)

- The loadbalancer was added to the frontend service and the listener rule for HTTP was added.

![alt text](materials/image-71.png)

- The service were running successfully.

![alt text](materials/image-78.png)

- Used the load balancer DNS name to access the frontend service.

- The frontend service was successfully accessed using the load balancer DNS name in the browser.

![alt text](materials/image-76.png)

- The HTTP listener was edited to redirect HTTP traffic to HTTPS.

![alt text](materials/image-72.png)

- The HTTP listener rule was added to redirect HTTP traffic to HTTPS.

![alt text](materials/image-73.png)

- The HTTP traffic was successfully redirected to HTTPS.

![alt text](materials/image-74.png)

10.**_A record was created within the hosted zone `krishnapathak.devsecops.prajesh.com.np` and created a subdomain._**

- The record was created with the type CNAME and the value was set to the load balancer DNS name and the subdomain was set to `frontend.krishnapathak.devsecops.prajesh.com.np`.

![alt text](materials/image-75.png)

- The record was successfully created and it was accessed in the browser.

![alt text](materials/image-77.png)

- It was successfully running at `frontend.krishnapathak.devsecops.prajesh.com.np`.

11. **_The backend service could not be accessed using the service connect as the frontend service was not able to discover the backend services._**

```nginx
server {
    listen 80;
    server_name _;

    root /var/www/html;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location /api/blogs {
        proxy_pass http://backend2.krishna-fullstack-namespace:3001;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location /api/comments {
        proxy_pass http://backend2.krishna-fullstack-namespace:3001;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

}
```

- The nginx configuration was updated to route the requests to the backend services using the service connect DNS names.

- After the nginx configuration the frontend service could then forward the requests to the backend services.

![alt text](materials/image2.png)

- The backend was giving 426 error as the backend service was not connected to the database.

---

### 3. Using Terraform

- FE: S3 + Cloudfront (URL: frontend.<yourname>.devsec………….)
- BE: Deploy ECS Fargate using task definition, ECS Service, ALB(Public Subnets) (URL: backend.<yourname>.devsec………….)
- DB: RDS
- Show your application browsing via Route53 (frontend, backends)

**_Answer:_**

```mermaid
flowchart TD
    A[User] --> B[Route53 DNS]

    B --> C[frontend.domain.com]
    B --> D[backend1.domain.com]
    B --> E[backend2.domain.com]

    C --> F[CloudFront]
    F --> G[S3 Bucket<br/>Static Files]

    D --> H[Application Load Balancer]
    E --> H

    H --> I[ECS Service 1<br/>Port 3000]
    H --> J[ECS Service 2<br/>Port 3001]

    I --> K[Backend Container 1]
    J --> L[Backend Container 2]

    K --> M[RDS PostgreSQL]
    L --> M

    M --> N[Secrets Manager<br/>DB Credentials]
```

---

```mermaid
flowchart TD
  O[main.tf] --> P[s3 module]
  O --> Q[cloudfront module]
  O --> R[ecs module]
  O --> S[rds module]
  O --> T[route53 module]
```

- I created the infrastructure in a modular way using Terraform. The modules are created for each service and the main.tf file is used to call the modules.

```

ECS-Folder
├── .terraform
├── dist
│ ├── assets
│ │ ├── index.html
│ │ └── vite.svg
├── modules
│ ├── cloudfront
│ │ ├── main.tf
│ │ ├── output.tf
│ │ └── variables.tf
│ ├── ecs
│ │ ├── main.tf
│ │ ├── outputs.tf
│ │ └── variables.tf
│ ├── rds
│ │ ├── kms.tf
│ │ ├── main.tf
│ │ ├── outputs.tf
│ │ ├── parameter.tf
│ │ └── variables.tf
│ ├── route53
│ │ ├── main.tf
│ │ └── variables.tf
│ └── s3
│ ├── main.tf
│ ├── output.tf
│ └── variables.tf
├── terraform.lock.hcl
├── main.tf
├── outputs.tf
├── terraform.tfstate
├── terraform.tfstate.backup
├── terraform.tfvars
└── variables.tf

```

1. First I created the S3 bucket to host the frontend application.

```js
resource "aws_s3_bucket" "krishna-static-bucket" {
  bucket_prefix = var.bucket_name

  tags = {
    Name    = var.bucket_name
    Creator = var.creator
  }
}

resource "aws_s3_bucket_public_access_block" "block" {
  bucket = aws_s3_bucket.krishna-static-bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_policy" "bucket_policy" {
  bucket = aws_s3_bucket.krishna-static-bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          AWS = var.cloudfront_origin_access_identity_arn
        }
        Action   = "s3:GetObject"
        Resource = "${aws_s3_bucket.krishna-static-bucket.arn}/*"
      }
    ]
  })
}

resource "aws_s3_object" "frontend_files" {
  for_each = fileset("${path.module}/../dist", "**/*")

  bucket = aws_s3_bucket.krishna-static-bucket.id
  key    = each.value
  source = "${path.module}/../dist/${each.value}"
  etag   = filemd5("${path.module}/../dist/${each.value}")
}
```

- The S3 bucket was created with no public access and the bucket policy was set to allow CloudFront to access the S3 bucket.

- The S3 bucket was created with the name `krishna-static-bucket` and the bucket policy was set to allow CloudFront to access the S3 bucket using the CloudFront origin access identity.

- The S3 bucket was successfully created and the static website hosting was enabled.

- The dist folder which included the build files of the frontend application was uploaded to the S3 bucket using the `aws_s3_object` resource where each file in the dist folder was uploaded as an object in the S3 bucket.

2. Then I created the CloudFront distribution to serve the frontend application.

```js
resource "aws_cloudfront_distribution" "static_distribution" {
  origin {
    domain_name = var.bucket_regional_domain_name
    origin_id   = "S3Origin"

    s3_origin_config {
      origin_access_identity = aws_cloudfront_origin_access_identity.origin_access_identity.cloudfront_access_identity_path
    }
  }

  default_root_object = "index.html"
  enabled             = true
  aliases             = [var.alias_name]
  custom_error_response {
    error_code         = 404
    response_code      = 200
    response_page_path = "/index.html"
  }


  custom_error_response {
    error_code         = 403
    response_code      = 200
    response_page_path = "/index.html"
  }

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "S3Origin"

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }
    viewer_protocol_policy = "redirect-to-https"
  }
  price_class = "PriceClass_100"

  viewer_certificate {
    acm_certificate_arn      = var.acm_certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  tags = {
    Name    = "cloudfront-distribution-${var.bucket_name}"
    Creator = var.creator
  }
}

resource "aws_cloudfront_origin_access_identity" "origin_access_identity" {
  comment = "Origin Access Identity for S3 bucket"
}
```

- The CloudFront distribution was created with the S3 bucket as the origin and the default root object set to `index.html`.

- **_The error responses which occurs in react application were handled by redirecting to `index.html` for 404 and 403 errors._**

- The CloudFront distribution was created with the alias name set to `frontend.krishnapathak.devsecops.prajesh.com.np` and the SSL certificate was selected from ACM which was created in the previous assignment.

- The cloudfront distribution was successfully created.

3. Then I created the ECS cluster and ALB to deploy the backend application.

```js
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
```

- The ALB security group was created to allow inbound traffic on ports 80, 443, 3000, and 3001.

```js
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
```

- The ECS cluster was created and the capacity provider was set to FARGATE.

```js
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
```

- The ALB of application type was created with the security group and the public subnets.

```js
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
```

- The HTTP listener was created to redirect traffic to HTTPS and the HTTPS listener was created with the SSL certificate which we had already created.

```js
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
```

- The target groups were created for the backend services with the health check path set to `/health`.

```js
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
```

- The listener rules were created to route traffic to the target groups based on the host header from `https://backend1.krishnapathak.devsecops.prajesh.com.np` and `https://backend2.krishnapathak.devsecops.prajesh.com.np`.

```js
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
```

- The IAM role for ECS task execution was created with the AmazonECSTaskExecutionRolePolicy policy attached to it which allows the ECS tasks to pull images from ECR and write logs to CloudWatch.

```js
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
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
        Resource = "*"
      },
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
```

- The IAM role for ECS task was created with the policy to allow access to SSM and Secrets Manager to fetch the database credentials and RDS to connect to the database.

```js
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
      executeCommandConfiguration = {
        logging = "DEFAULT"
      }
    }
  ])
}
```

- The ECS task definitions were created for the backend services with the required CPU and memory and the container definitions were set with the ECR images and environment variables which was passed to the containers.

```js
    { name = "PORT", value = "3000" },
    { name = "DB_HOST", value = "krishana-rds-instance.cmfqow4ewt10.us-east-1.rds.amazonaws.com" },
    { name = "DB_PORT", value = "5432" },
    { name = "DB_NAME", value = "krishna_db" },
    { name = "DB_USER", value = "krishna" },
    { name = "DB_PASSWORD", value = "hellosaurav" },
    { name = "DB_CLIENT", value = "pg" },
    { name = "NODE_ENV", value = "prod" },
    { name = "CLERK_PUBLISHABLE_KEY", value = "pk_test_cmVndWxhci1zYXR5ci0zMS5jbGVyay5hY2NvdW50cy5kZXYk" },
    { name = "CLERK_SECRET_KEY", value = "sk_test_tFTEZn6QogIWeBc8XBLVt4juxAIEXzz2Coyg9Dc6Mv" },
    { name = "CLIENT_URL", value = "https://frontend.krishnapathak.devsecops.prajeshpradhan.com.np" }
```

```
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
```

- The ECS services were created for the backend services with the load balancer and target group attached to it and the network configuration was set to use the public subnets and the security group for the ALB.

4. Then I created the RDS instance for the database.

```js
resource "aws_db_subnet_group" "db_subnet_group" {
  name        = "main"
  subnet_ids  = var.subnet_ids
  description = "Main subnet group for RDS instance"
  tags        = var.tags
}
```

- Created the RDS subnet group with the public subnets of our group VPC.

```js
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
```

- Created the security group for the RDS instance to allow inbound traffic on port 5432 from the ALB security group by using it as referenced security group.

```js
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
```

- Created the Secrets Manager secret to store the database credentials and the secret version to store the username and password in JSON format.

```js
data "aws_caller_identity" "current" {}

resource "aws_kms_key" "kms_key" {
  description             = "An example symmetric encryption KMS key"
  enable_key_rotation     = true
  deletion_window_in_days = 20
  policy = jsonencode({
    Version = "2012-10-17"
    Id      = "key-default-1"
    Statement = [
      {
        Sid    = "Enable IAM User Permissions"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        },
        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "Allow administration of the key"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:user/krishnapathak"
        },
        Action = [
          "kms:ReplicateKey",
          "kms:Create*",
          "kms:Describe*",
          "kms:Enable*",
          "kms:List*",
          "kms:Put*",
          "kms:Update*",
          "kms:Revoke*",
          "kms:Disable*",
          "kms:Get*",
          "kms:Delete*",
          "kms:ScheduleKeyDeletion",
          "kms:CancelKeyDeletion"
        ],
        Resource = "*"
      },
      {
        Sid    = "Allow use of the key"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:user/krishnapathak"
        },
        Action = [
          "kms:DescribeKey",
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:ReEncrypt*",
          "kms:GenerateDataKey",
          "kms:GenerateDataKeyWithoutPlaintext"
        ],
        Resource = "*"
      },
      {
        Sid : "AllowEC2ToUseKeyForSecretsManager",
        Effect : "Allow",
        Principal : {
          AWS : var.ecs_to_rds_role_arn
        },
        Action : [
          "kms:Decrypt",
          "kms:Encrypt",
          "kms:GenerateDataKey",
          "kms:DescribeKey"
        ],
        Resource : "*"
      }
    ]
  })
  tags = var.tags
}
```

- Created the KMS key for encryption of the RDS instance and the Secrets Manager secret. The key policy was set to allow the IAM user `krishnapathak` to manage the key and allow the ECS task role to use the key for Secrets Manager.

````js
```js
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
````

- Created the RDS instance with the database name, port, username and password used from the Secrets Manager secret. The RDS instance was created with the security group and subnet group created earlier.

- The RDS instance was created with instance class `db.t3.micro`.

- The RDS instance was successfully created and the endpoint was used to connect to the database from the backend services.

5. Then I created the Route53 records for the frontend and backend services.

```js
resource "aws_route53_record" "frontend_alias" {
  zone_id = var.zone_id
  name    = "frontend.${var.domain_name}"
  type    = "A"

  alias {
    name                   = var.name
    zone_id                = var.hosted_zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "backend1_alias" {
  zone_id = var.zone_id
  name    = "${var.backend1_subdomain}.${var.domain_name}"
  type    = "A"

  alias {
    name                   = var.alb_domain_name
    zone_id                = var.alb_zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "backend2_alias" {
  zone_id = var.zone_id
  name    = "${var.backend2_subdomain}.${var.domain_name}"
  type    = "A"

  alias {
    name                   = var.alb_domain_name
    zone_id                = var.alb_zone_id
    evaluate_target_health = true
  }
}
```

- Created the Route53 record for the frontend service with the alias to the CloudFront distribution and the backend services with the alias to the ALB.

- The records were created with the subdomains `frontend.krishnapathak.devsecops.prajesh.com.np`, `backend1.krishnapathak.devsecops.prajesh.com.np`, and `backend2.krishnapathak.devsecops.prajesh.com.np`.

6. Finally, I created the `main.tf` file to call the modules and pass the required variables.

```js
module "ecs" {
  source                = "./modules/ecs"
  vpc_id                = var.vpc_id
  subnet_ids            = var.subnet_ids
  creator               = var.creator
  secretsmanager_secret = module.rds.secretsmanager_secret
  db_instance_arn       = module.rds.db_instance_arn
  certificate_arn       = var.acm_certificate_arn
  domain_name           = var.domain_name
}

module "s3" {
  source                                = "./modules/s3"
  bucket_name                           = var.bucket_name
  cloudfront_origin_access_identity_arn = module.cloudfront.origin_access_arn
  creator                               = var.creator
}

module "cloudfront" {
  source                      = "./modules/cloudfront"
  bucket_name                 = module.s3.bucket_name
  bucket_regional_domain_name = module.s3.bucket_regional_domain_name
  alias_name                  = var.alias_name
  acm_certificate_arn         = var.acm_certificate_arn
  creator                     = var.creator
}

data "aws_route53_zone" "selected" {
  name = var.domain_name
}

module "route53" {
  source             = "./modules/route53"
  name               = module.cloudfront.domain_name
  hosted_zone_id     = module.cloudfront.zone_id
  domain_name        = data.aws_route53_zone.selected.name
  zone_id            = data.aws_route53_zone.selected.zone_id
  backend1_subdomain = var.backend1_subdomain
  backend2_subdomain = var.backend2_subdomain
  alb_domain_name    = module.ecs.alb_dns_name
  alb_zone_id        = module.ecs.alb_zone_id
}

module "rds" {
  source              = "./modules/rds"
  subnet_ids          = var.subnet_ids
  vpc_id              = var.vpc_id
  public_subnet       = var.public_subnet
  ecs_sg              = module.ecs.ecs_sg_id
  ecs_to_rds_role_arn = module.ecs.ecs_task_role_arn
}
```

- The `main.tf` file calls the modules created for S3, CloudFront, ECS, RDS, and Route53 and passes the required variables.

- The variables are defined in the `variables.tf` file and the values are set in the `terraform.tfvars` file which is in the [code](./code) directory.

---

## Final Workflow of the ECS Fargate Deployment:

1. The terraform project was initialized using the command `terraform init` and then applied using `terraform apply`.

2. The static frontend files were uploaded to the S3 bucket usng the `aws_s3_object` resource and the static website was deployed using CloudFront.

![alt text](materials/image-79.png)

The route53 records that was created for the frontend service was accessed by `https://frontend.krishnapathak.devsecops.prajesh.com.np`.

![alt text](materials/image-80.png)

3. The two different backend services were deployed using ECS Fargate with the task definitions and services created. It could be accessed using the URLs `https://backend1.krishnapathak.devsecops.prajesh.com.np` and `https://backend2.krishnapathak.devsecops.prajesh.com.np` from the route53 alias records.

- The `/api/users` was accessed to check if the backend was working or not and it gave clerk error which was the expected.

![alt text](materials/image-85.png)

- I had kept /health api endpoint check for both the backend.

![alt text](materials/image-82.png)

- The `/api/blogs` in the second backend could be used to list the blogs in my application.

![alt text](materials/image-84.png)

![alt text](materials/image-83.png)

4. Since the backend records were working I migrated the database inside the container of the backend task using ecs exec command.

```bash
aws ecs execute-command \
  --cluster <your-cluster-name> \
  --task <your-task-id> \
  --container <your-container-name> \
  --interactive \
  --command "bash"
```

![alt text](materials/image1.png)

- Then migrated inside the container using yarn migrate command.

- Similarly migrated the second backend database using the same command.

![alt text](materials/image3.png)

- Then i could create user and blog using the backend services.

![alt text](materials/image4.png)

![alt text](materials/image6.png)

- Comments could also be added to the blogs.

![alt text](materials/image7.png)

- The blogs were running successfully and the frontend service was able to access the backend services using the route53 records by the alb listener rules.

---

**_Architecture Diagram:_**

![alt text](materials/imagee.png)

---
