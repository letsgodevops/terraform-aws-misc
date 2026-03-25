resource "aws_security_group" "master_sg" {
  name        = "${local.name}-rds"
  description = "RDS ${local.name}"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = local.name
    Environment = var.environment
  }
}

resource "aws_security_group_rule" "master_ingress_sgs" {
  for_each = var.master_ingress_sgs

  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  type                     = "ingress"
  security_group_id        = aws_security_group.master_sg.id
  source_security_group_id = each.value
  description              = each.key
}
