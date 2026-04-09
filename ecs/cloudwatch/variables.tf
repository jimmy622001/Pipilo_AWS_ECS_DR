variable "environment" {
  description = "Environment name, for example dev, prod, or dr"
  type        = string
}

variable "retention_in_days" {
  description = "CloudWatch log retention in days"
  type        = number
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}