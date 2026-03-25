resource "aws_acm_certificate" "this" {
  domain_name               = var.domain_name
  subject_alternative_names = var.wildcard ? ["*.${var.domain_name}"] : null

  validation_method = "DNS"

  tags = {
    Name        = var.domain_name
    Environment = var.environment
  }

  // It's recommended to specify create_before_destroy = true in a lifecycle block
  // to replace a certificate which is currently in use (eg, by aws_lb_listener).
  lifecycle {
    create_before_destroy = true
  }

  options {
    certificate_transparency_logging_preference = "ENABLED"
  }
}

locals {
  // Convert list of maps from aws_acm_certificate to map of domain_name => options map
  validation = { for v in aws_acm_certificate.this.domain_validation_options : v.domain_name => v }

  domains = var.wildcard ? [var.domain_name, "*.${var.domain_name}"] : [var.domain_name]
  caa_records = merge(
    { for ca in var.caa_issuers : "issue:${ca}" => "0 issue \"${ca}\"" },
    { for ca in var.caa_issuers_wild : "issuewild:${ca}" => "0 issuewild \"${ca}\"" }
  )
}

resource "aws_route53_record" "cert_validation" {
  for_each = toset(local.domains)

  name            = local.validation[each.value]["resource_record_name"]
  type            = local.validation[each.value]["resource_record_type"]
  records         = [local.validation[each.value]["resource_record_value"]]
  ttl             = 60
  zone_id         = var.aws_route53_zone_id
  allow_overwrite = true
}

resource "aws_acm_certificate_validation" "this" {
  certificate_arn         = aws_acm_certificate.this.arn
  validation_record_fqdns = [for record in aws_route53_record.cert_validation : record.fqdn]

  timeouts {
    create = "5m"
  }
}

resource "aws_route53_record" "caa" {
  for_each        = local.caa_records
  allow_overwrite = true
  name            = var.domain_name
  records         = [each.value]
  ttl             = 60
  type            = "CAA"
  zone_id         = var.aws_route53_zone_id
}

