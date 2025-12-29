// Invite cloudflare user as super admin to the account
terraform {
  required_providers {

    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4"
    }
  }
}

data "cloudflare_accounts" "main" {
  name = ""
}

variable "super_admins" {}
variable "admins" {}

data "cloudflare_account_roles" "account_roles" {
  account_id = data.cloudflare_accounts.main.accounts[0].id
}

locals {
  roles_by_name = {
    for role in data.cloudflare_account_roles.account_roles.roles :
    role.name => role
  }
}

resource "cloudflare_account_member" "super_admin" {
  for_each      = toset(var.super_admins)
  account_id    = data.cloudflare_accounts.main.accounts[0].id
  email_address = each.value
  role_ids      = [local.roles_by_name["Super Administrator - All Privileges"].id]
}

resource "cloudflare_account_member" "admin" {
  for_each      = toset(var.admins)
  account_id    = data.cloudflare_accounts.main.accounts[0].id
  email_address = each.value
  role_ids      = [local.roles_by_name["Administrator"].id]
}
