data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

locals {
  # Locals are here in case we want to extend this module with functionality of merging configruations etc.
  env_vars     = var.environment_variables
  secrets_from = var.secrets_from

  region     = data.aws_region.current.name
  account_id = data.aws_caller_identity.current.account_id
}

output "env_vars_as_object_list" {
  value       = [for k, v in local.env_vars : { "name" : k, "value" : v }]
  description = "List of {name:(...), value:(...) objects}"
}

output "secrets_as_object_list" {
  value       = [for k, v in local.secrets_from : { "name" : k, "valueFrom" : "arn:aws:ssm:${local.region}:${local.account_id}:parameter${v}" }]
  description = "List of {name:(...), valueFrom:(...) objects}"
}
