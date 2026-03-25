output "arn" {
  description = "The Amazon Resource Name (ARN) that identifies the cluster"
  value       = aws_ecs_cluster.main.arn
}

output "id" {
  description = "The Amazon ID that identifies the cluster"
  value       = aws_ecs_cluster.main.id
}

output "configuration" {
  value = {
    name = aws_ecs_cluster.main.name
    id   = aws_ecs_cluster.main.id
    arn  = aws_ecs_cluster.main.arn

    // internal ALB
    internal_lb_security_group_id = var.internal_load_balancer ? aws_security_group.internal_lb[0].id : ""
    internal_lb_listener_arn      = var.internal_load_balancer ? aws_lb_listener.internal_https[0].arn : ""
    internal_lb_dns_name          = var.internal_load_balancer ? aws_lb.internal[0].dns_name : ""
    internal_lb_zone_id           = var.internal_load_balancer ? aws_lb.internal[0].zone_id : ""
    internal_lb_arn_suffix        = var.internal_load_balancer ? aws_lb.internal[0].arn_suffix : ""

    // external ALB
    external_lb_security_group_id = var.external_load_balancer ? aws_security_group.external_lb[0].id : ""
    external_lb_listener_arn      = var.external_load_balancer ? aws_lb_listener.external_https[0].arn : ""
    external_lb_dns_name          = var.external_load_balancer ? aws_lb.external[0].dns_name : ""
    external_lb_zone_id           = var.external_load_balancer ? aws_lb.external[0].zone_id : ""
    external_lb_arn_suffix        = var.external_load_balancer ? aws_lb.external[0].arn_suffix : ""
  }
}
