
variable "alternative_domains" {
  type = set(string)
}

variable "main_domain" {

}


variable "primary_servers" {
  type = list(string)
}

variable "fallback_servers" {
  type    = list(string)
  default = null
}

variable "alert_emails" {

}

variable "zone_id" {

}
