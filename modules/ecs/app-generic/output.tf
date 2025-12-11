locals {
  ecr_url       = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${data.aws_region.current.name}.amazonaws.com"
  ecr_repo_name = var.ecr_repo_name != null ? var.ecr_repo_name : "${var.environment}"
}

output "config" {
  value = {
    security_group_id                = var.security_group_id == "" ? aws_security_group.this[0].id : var.security_group_id
    iam_role_task_execution_role_arn = aws_iam_role.task_execution_role.arn
    ecs_cluster_config               = var.ecs_cluster_configuration
    vpc_id                           = var.vpc_id
    private_subnet_ids               = var.private_subnet_ids
    public_subnet_ids                = var.public_subnet_ids
    route53_zone_id                  = var.route53_zone_id
    environment                      = var.environment
    application                      = var.application
    cloudflare_zone_id               = var.cloudflare_zone_id
    ecr_repo                         = "${local.ecr_url}/${local.ecr_repo_name}"
    project                          = null
  }
}

output "security_group_id" {
  value = var.security_group_id == "" ? aws_security_group.this[0].id : var.security_group_id
}
