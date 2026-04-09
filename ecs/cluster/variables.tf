variable "environment" {
  description = "Environment name, for example dev, prod, or dr"
  type        = string
}

variable "resource_prefix" {
  description = "Prefix used for ECS cluster resources"
  type        = string
}

variable "enable_container_insights" {
  description = "Whether ECS container insights should be enabled"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}