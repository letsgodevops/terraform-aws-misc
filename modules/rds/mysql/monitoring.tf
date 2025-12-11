module "dashboard" {
  source = "github.com/letsgodevops/terraform-aws-cloudwatch//modules/dashboards/rds?ref=v0.0.4"

  section_name = "${var.environment}-${var.name}"
  db_instance  = aws_db_instance.this
}

