variable "environment" {
  type = string
}

variable "internal_load_balancer" {
  type        = bool
  description = "Enables an Application Load Balancer with Internal access only"
  default     = false
}

variable "external_load_balancer" {
  type        = bool
  description = "Enables public Application Load Balancer"
  default     = false
}

variable "base_domain" {
  type        = string
  description = "Base domain used for this environment"
}

variable "overwrite_internal_domain" {
  type        = string
  description = "Force custom internal domain name"
  default     = ""
}

variable "non_prod_vpc_name" {
  type        = string
  description = "VPC name for non-prod environments"
  default     = "dev"

}
