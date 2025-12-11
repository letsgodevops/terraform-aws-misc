resource "aws_security_group" "this" {
  count       = var.security_group_id == "" ? 1 : 0
  name        = local.service_name
  description = local.service_name
  vpc_id      = var.vpc_id

  tags = local.tags
}

resource "aws_security_group_rule" "allow_all_egress" {
  count             = var.security_group_id == "" ? 1 : 0
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.this[0].id
}
