resource "aws_ecr_repository" "repo" {
  for_each = toset(var.repositories)

  name = "${var.environment}/${each.key}"

  tags = {
    Name        = each.key
    Environment = var.environment
  }
}
