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

# https://docs.aws.amazon.com/acm/latest/userguide/setup.html
variable "caa_issuers" {
  type        = set(string)
  default     = ["amazon.com"]
  description = "List of CA Authorized to issue certificates"
}

variable "caa_issuers_wild" {
  type        = set(string)
  default     = [";"]
  description = "List of CA Authorized to issue wild certificates (do not use with HTTP validation)"
}
