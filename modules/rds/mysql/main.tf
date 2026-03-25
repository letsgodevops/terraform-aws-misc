locals {
  name = "${var.environment}-${var.name}"
  tags = {
    Name        = local.name
    Environment = var.environment
  }
  db_name = replace(lower(var.name), "/[^a-z0-9]/", "")
}

resource "aws_db_instance" "this" {
  identifier                   = local.name
  allocated_storage            = var.allocated_storage
  engine                       = "mysql"
  engine_version               = var.engine_version
  instance_class               = var.instance_class
  storage_type                 = var.storage_type
  db_name                      = local.db_name
  username                     = local.db_name
  password                     = random_string.password.result
  backup_retention_period      = 30
  multi_az                     = var.environment == "prod" ? true : var.non_prod_multi_az
  publicly_accessible          = false
  apply_immediately            = true
  vpc_security_group_ids       = [aws_security_group.master_sg.id]
  db_subnet_group_name         = var.db_subnet_group_name
  skip_final_snapshot          = false
  final_snapshot_identifier    = "${local.name}-final"
  auto_minor_version_upgrade   = false
  allow_major_version_upgrade  = true
  copy_tags_to_snapshot        = true
  storage_encrypted            = true
  max_allocated_storage        = 500
  performance_insights_enabled = false

  deletion_protection = var.environment == "prod" ? true : false

  tags = local.tags
}

resource "random_string" "password" {
  length  = 16
  special = false
}

resource "aws_ssm_parameter" "database_url" {
  name        = "/${var.environment}/${var.name}/DATABASE_URL"
  description = "Database url"
  type        = "SecureString"

  value     = "mysql://${aws_db_instance.this.username}:${random_string.password.result}@${aws_db_instance.this.endpoint}/${aws_db_instance.this.db_name}"
  overwrite = true

  tags = {
    Name        = "DATABASE_URL"
    Environment = var.environment
  }
}

resource "aws_ssm_parameter" "database_password" {
  name        = "/${var.environment}/${var.name}/DATABASE_PASSWORD"
  description = "Database passwowrd"
  type        = "SecureString"
  value       = random_string.password.result
  overwrite   = true

  tags = {
    Name        = "DATABASE_PASSWORD"
    Environment = var.environment
  }
}
