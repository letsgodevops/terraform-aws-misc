resource "random_password" "this" {
  length  = 33
  special = false
}

resource "aws_ssm_parameter" "this" {
  name        = "/${var.environment}/${var.name}/APP_SECRET"
  description = "${var.name} Application Secret"
  type        = "SecureString"
  value       = random_password.this.result
  overwrite   = true

  tags = {
    Name        = "APP_SECRET"
    Application = var.name
    Environment = var.environment
  }
}
