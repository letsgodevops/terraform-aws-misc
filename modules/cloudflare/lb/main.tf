
resource "cloudflare_load_balancer" "main" {
  zone_id = var.zone_id
  name    = var.main_domain

  fallback_pool_id = local.fallback_enabled ? cloudflare_load_balancer_pool.fallback[0].id : null
  default_pool_ids = [cloudflare_load_balancer_pool.main.id]

  steering_policy = "off"
  proxied         = true
}


locals {
  fallback_enabled = var.fallback_servers != null ? true : false
}


resource "cloudflare_record" "alternative_domains" {
  for_each = var.alternative_domains
  zone_id  = var.zone_id
  name     = each.value
  value    = var.main_domain
  type     = "CNAME"
  proxied  = true
}

//create privided cloudflare dns records for load balancer
# resource "cloudflare_load_balancer_pool" "dns_records" {
#   for_each         = toset(var.domains)
#   zone_id          = var.zone_id
#   name             = each.value
#   type             = "A"
#   ttl              = 1
#   proxied          = true
#   load_balancer_id = cloudflare_load_balancer.main.id
# }

//Add cloudflare provider dependency
terraform {
  required_providers {

    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4"
    }
  }
}


data "cloudflare_accounts" "example_accounts" {
  name = ""
}

resource "cloudflare_load_balancer_pool" "main" {
  account_id = data.cloudflare_accounts.example_accounts.accounts[0].id
  name       = "main"

  dynamic "origins" {
    for_each = var.primary_servers

    content {
      name    = origins.value
      address = origins.value
      enabled = true
    }
  }

  monitor = cloudflare_load_balancer_monitor.main.id
}




locals {
  path     = "/"
  interval = 60
  retries  = 2
  #   allow_insecure = false
  allow_insecure = true
}
resource "cloudflare_load_balancer_monitor" "main" {
  account_id     = data.cloudflare_accounts.example_accounts.accounts[0].id
  type           = "https"
  expected_body  = "alive"
  expected_codes = "2xx"
  method         = "GET"
  timeout        = 7
  path           = local.path
  interval       = local.interval
  retries        = local.retries
  description    = "Https monitor for main pool"
  #   header {
  #     header = "Host"
  #     values = ["example.com"]
  #   }
  allow_insecure   = local.allow_insecure
  follow_redirects = true
  #   probe_zone       = "example.com"
}


resource "cloudflare_notification_policy" "alert" {
  account_id = data.cloudflare_accounts.example_accounts.accounts[0].id
  name       = "Load Balancer Alerts"
  enabled    = true
  alert_type = "load_balancing_health_alert"

  dynamic "email_integration" {
    for_each = var.alert_emails

    content {
      id = email_integration.value
    }
  }
}


resource "cloudflare_load_balancer_pool" "fallback" {
  count      = local.fallback_enabled ? 1 : 0
  account_id = data.cloudflare_accounts.example_accounts.accounts[0].id
  name       = "fallback"

  dynamic "origins" {
    for_each = var.fallback_servers

    content {
      name    = origins.value
      address = origins.value
      enabled = true
    }
  }
}
