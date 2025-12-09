locals {
  alb_internal_name = "${local.full_name}-internal"
  alb_internal_tags = {
    Environment = var.environment
    Name        = local.alb_internal_name
    Creator     = "Terraform"
  }
}

resource "aws_security_group" "internal_lb" {
  count       = var.internal_load_balancer ? 1 : 0
  name        = local.alb_internal_name
  description = local.alb_internal_name
  vpc_id      = data.aws_vpc.main.id

  tags = local.alb_internal_tags
}

resource "aws_security_group_rule" "internal_lb_allow_all_egress" {
  count             = var.internal_load_balancer ? 1 : 0
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.internal_lb[0].id
}

resource "aws_security_group_rule" "internal_lb_allow_http" {
  count             = var.internal_load_balancer ? 1 : 0
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"] // this is internal so this has no meaning
  security_group_id = aws_security_group.internal_lb[0].id
}

resource "aws_security_group_rule" "internal_lb_allow_https" {
  count             = var.internal_load_balancer ? 1 : 0
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"] // this is internal so this has no meaning
  security_group_id = aws_security_group.internal_lb[0].id
}

resource "aws_lb" "internal" {
  count              = var.internal_load_balancer ? 1 : 0
  name               = local.alb_internal_name
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.internal_lb[0].id]
  subnets            = data.aws_subnets.private.ids
  idle_timeout       = 60

  enable_deletion_protection = false

  tags = local.alb_internal_tags
}

resource "aws_lb_listener" "internal-default" {
  count             = var.internal_load_balancer ? 1 : 0
  load_balancer_arn = aws_lb.internal[0].arn
  port              = "80"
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

resource "aws_lb_listener" "internal_https" {
  count             = var.internal_load_balancer ? 1 : 0
  load_balancer_arn = aws_lb.internal[0].arn
  port              = "443"
  protocol          = "HTTPS"

  // https://docs.aws.amazon.com/elasticloadbalancing/latest/application/create-https-listener.html#describe-ssl-policies
  // default and recommended SSL Policy
  ssl_policy      = "ELBSecurityPolicy-2016-08"
  certificate_arn = data.aws_acm_certificate.default.arn

  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/plain"
      message_body = "not found"
      status_code  = "404"
    }
  }
}
