variable "environment" {
  type = string
}

variable "application" {
  description = "The application name"
}

variable "vpc_id" {
  type = string
}

variable "private_subnet_ids" {
  description = "Private subnets"
  default     = []
}

variable "public_subnet_ids" {
  default = []
}

variable "ecs_cluster_configuration" {}

variable "route53_zone_id" {}

variable "cloudflare_zone_id" {
  default = null
}

variable "ecr_repo_name" {
  default     = null
  type        = string
  description = "Use non-standard ecr repository"
}

variable "security_group_id" {
  default = ""
}
