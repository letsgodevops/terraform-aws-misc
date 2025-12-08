variable "domain_name" {
  type = string
}

variable "domain_zone" {
  type = string
}

variable "environment" {
  type = string
}

variable "wildcard" {
  type    = bool
  default = false
}

variable "aws_route53_zone_id" {
  type = string
}
