variable "environment" {
  description = "Environment name, for example dev, prod, or dr"
  type        = string
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}