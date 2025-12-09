locals {
  full_name = var.environment

  tags = {
    Environment = var.environment
    Name        = "${var.environment}"
    Creator     = "Terraform"
  }
}

resource "aws_ecs_cluster" "main" {
  name = local.full_name
  tags = local.tags
  # capacity_providers = ["FARGATE", "FARGATE_SPOT"]

  setting {
    name  = "containerInsights"
    value = "enhanced"
    #    value = var.environment == "prod" ? "enhanced" : "disabled"
  }
}

resource "aws_ecs_cluster_capacity_providers" "main" {
  cluster_name = aws_ecs_cluster.main.name

  capacity_providers = ["FARGATE", "FARGATE_SPOT"]
}
