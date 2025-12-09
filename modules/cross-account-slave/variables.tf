variable "master_account_ids" {
}

variable "iam_role_name" {
  type = string
}

variable "iam_path" {
  default = "/"
}

variable "policy_arn" {
  type    = string
  default = null
}

variable "policy_arns" {
  default = []
}
