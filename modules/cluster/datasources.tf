data "aws_region" "current" {}
locals {
  #TODO: Fix this
  vpc_name = var.environment == "prod" ? "prod" : var.non_prod_vpc_name
  region   = data.aws_region.current.name
}

data "aws_vpc" "main" {
  filter {
    name   = "tag:Environment"
    values = [local.vpc_name]
  }
}

data "aws_subnets" "public" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }

  filter {
    name   = "tag:Name"
    values = ["${local.vpc_name}-public-${local.region}a", "${local.vpc_name}-public-${local.region}b"]
  }
}

data "aws_subnets" "private" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }

  filter {
    name   = "tag:Name"
    values = ["${local.vpc_name}-private-${local.region}a", "${local.vpc_name}-private-${local.region}b"]
  }
}

locals {
  internal_domain = var.overwrite_internal_domain == "" ? "internal.${var.base_domain}" : var.overwrite_internal_domain
}

data "aws_acm_certificate" "default" {
  domain   = local.internal_domain
  statuses = ["ISSUED"]
}
