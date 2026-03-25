# module "rds_alarms" {
#   count = var.disable_alarms == true ? 0 : 1

#   enabled = true
#   source  = "../../cloudwatch/alarms/rds"

#   db_id   = aws_db_instance.this.id
#   db_name = local.name

#   warning_sns_topic_arns  = var.warning_sns_topic_arns
#   critical_sns_topic_arns = var.critical_sns_topic_arns

#   tags = local.tags
# }
