output "database_url_location" {
  value = aws_ssm_parameter.database_url.name
}

output "database_password_location" {
  value = aws_ssm_parameter.database_password.name
}

output "config" {
  value = {
    username = aws_db_instance.this.username,
    name     = aws_db_instance.this.db_name,
    port     = aws_db_instance.this.port,
    address  = aws_db_instance.this.address,
    engine   = aws_db_instance.this.engine,
  }
}
output "sg" {
  value = aws_security_group.master_sg.id
}

output "monitoring" {
  value = {
    widgets = module.dashboard.widgets
    # alarms = local.alarms
  }
}
