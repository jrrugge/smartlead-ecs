resource "aws_ecs_cluster" "this" {
  name = var.name
}

resource "aws_cloudwatch_log_group" "app" {
  name              = "/ecs/${var.name}"
  retention_in_days = var.log_retention_days
}

# Security: who can talk to whom
resource "aws_security_group" "tasks" {
  name        = "${var.name}-tasks"
  description = "App containers: only the load balancer may reach them"
  vpc_id      = var.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "tasks_from_alb" {
  security_group_id            = aws_security_group.tasks.id
  referenced_security_group_id = var.alb_security_group_id
  from_port                    = var.container_port
  to_port                      = var.container_port
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "alb_to_tasks" {
  security_group_id            = var.alb_security_group_id
  referenced_security_group_id = aws_security_group.tasks.id
  from_port                    = var.container_port
  to_port                      = var.container_port
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "tasks_to_db" {
  security_group_id            = aws_security_group.tasks.id
  referenced_security_group_id = var.db_security_group_id
  from_port                    = var.db_port
  to_port                      = var.db_port
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "db_from_tasks" {
  security_group_id            = var.db_security_group_id
  referenced_security_group_id = aws_security_group.tasks.id
  from_port                    = var.db_port
  to_port                      = var.db_port
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "tasks_https" {
  security_group_id = aws_security_group.tasks.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}

# The container's settings
resource "aws_ecs_task_definition" "app" {
  family                   = var.name
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = var.cpu
  memory                   = var.memory
  execution_role_arn       = aws_iam_role.execution.arn
  task_role_arn            = aws_iam_role.task.arn

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "X86_64"
  }

  container_definitions = jsonencode([{
    name      = "app"
    image     = var.image
    essential = true

    portMappings = [{
      containerPort = var.container_port
      protocol      = "tcp"
    }]

    environment = [
      { name = "SPRING_DATASOURCE_URL", value = "jdbc:postgresql://${var.db_address}:${var.db_port}/${var.db_name}" },
      { name = "SPRING_CLOUD_AWS_REGION_STATIC", value = var.region },
      { name = "SPRING_CLOUD_AWS_CREDENTIALS_ACCESS_KEY", value = "" },
      { name = "SPRING_CLOUD_AWS_CREDENTIALS_SECRET_KEY", value = "" },
      { name = "SPRING_CLOUD_AWS_SQS_ENDPOINT", value = "https://sqs.${var.region}.amazonaws.com" },
      { name = "AWS_QUEQUE_URL", value = var.queue_url },
      { name = "APP_QUEUE_NAME", value = var.queue_name },
      { name = "SERVER_PORT", value = "9090" },
      { name = "ENABLE_FAKE_HF", value = tostring(var.enable_fake_hf) },

      { name = "INFO_APP_VERSION", value = var.app_version },
      { name = "MANAGEMENT_ENDPOINTS_WEB_EXPOSURE_INCLUDE", value = "health,info" },
      { name = "MANAGEMENT_INFO_ENV_ENABLED", value = "true" },

      { name = "MANAGEMENT_OTLP_METRICS_EXPORT_ENABLED", value = "false" },
      { name = "MANAGEMENT_OTLP_TRACING_EXPORT_ENABLED", value = "false" },
      { name = "OTEL_TRACES_EXPORTER", value = "none" },
      { name = "OTEL_METRICS_EXPORTER", value = "none" },
      { name = "OTEL_LOGS_EXPORTER", value = "none" },
    ]

    secrets = [
      { name = "SPRING_DATASOURCE_USERNAME", valueFrom = "${var.db_secret_arn}:username::" },
      { name = "SPRING_DATASOURCE_PASSWORD", valueFrom = "${var.db_secret_arn}:password::" },
    ]

    logConfiguration = {
      logDriver = "awslogs"
      options = {
        "awslogs-group"         = aws_cloudwatch_log_group.app.name
        "awslogs-region"        = var.region
        "awslogs-stream-prefix" = "app"
      }
    }

    healthCheck = {
      command     = ["CMD-SHELL", "wget -qO- http://localhost:${var.container_port}/actuator/health/liveness || exit 1"]
      interval    = 15
      timeout     = 5
      retries     = 3
      startPeriod = 90
    }
  }])
}