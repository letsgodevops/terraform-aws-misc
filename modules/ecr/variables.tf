variable "environment" {
  type        = string
  description = "Environment name"
}

variable "repositories" {
  type        = list(string)
  description = "List of repositories that will be created under org name"
}
