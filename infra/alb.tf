# -----------------------------------------------------------------------------
# Application Load Balancer, Target Group & Listener
# -----------------------------------------------------------------------------
resource "aws_lb" "main" {
  #checkov:skip=CKV_AWS_91:Access logs S3 bucket omitted to minimize assignment cost
  #checkov:skip=CKV_AWS_150:Deletion protection disabled so terraform destroy can tear down stack
  #checkov:skip=CKV2_AWS_28:WAF omitted to avoid extra cost in assignment
  #checkov:skip=CKV2_AWS_20:HTTP listener used for assignment without custom domain/ACM cert
  name                       = "${local.name_prefix}-alb"
  internal                   = false
  load_balancer_type         = "application"
  security_groups            = [aws_security_group.alb.id]
  subnets                    = aws_subnet.public[*].id
  drop_invalid_header_fields = true
  enable_deletion_protection = false

  tags = {
    Name = "${local.name_prefix}-alb"
  }
}

resource "aws_lb_target_group" "app" {
  #checkov:skip=CKV_AWS_378:HTTP used inside private VPC between ALB and Fargate task
  name                 = "${local.name_prefix}-tg"
  port                 = var.app_port
  protocol             = "HTTP"
  vpc_id               = aws_vpc.main.id
  target_type          = "ip"
  deregistration_delay = 30

  health_check {
    enabled             = true
    path                = "/health"
    protocol            = "HTTP"
    port                = "traffic-port"
    healthy_threshold   = 2
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 15
    matcher             = "200"
  }

  tags = {
    Name = "${local.name_prefix}-tg"
  }
}

resource "aws_lb_listener" "http" {
  #checkov:skip=CKV_AWS_2:HTTP listener used for assignment without custom domain/ACM cert
  #checkov:skip=CKV_AWS_103:TLS not applicable on HTTP listener without custom domain/ACM cert
  load_balancer_arn = aws_lb.main.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}
