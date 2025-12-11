variable "environment" {
  type        = string
  description = "Environment name"
}

variable "name" {
  type        = string
  description = "Application name"
}

variable "vpc_id" {

}

variable "master_ingress_sgs" {
  type    = map(string)
  default = {}
}

variable "allocated_storage" {
  default = 5
}
variable "storage_type" {
  default = "gp2"
}
variable "engine_version" {
}

variable "instance_class" {
  default = "db.t3.micro"
}

variable "non_prod_multi_az" {
  default = false
}

variable "db_subnet_group_name" {
  type = string
}

variable "warning_sns_topic_arns" {
  description = "List of SNS topic ARNs which we'll use to send warning messages"
  default     = []
}

variable "critical_sns_topic_arns" {
  description = "List of SNS topic ARNs which we'll use to send critical messages"
  default     = []
}

variable "disable_alarms" {
  default = false
}
