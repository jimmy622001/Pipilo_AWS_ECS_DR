variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs"
  type        = list(string)
}

variable "allowed_cidr_blocks" {
  description = "CIDR blocks allowed to access the ALB"
  type        = list(string)
}

variable "target_group_port" {
  description = "Target group port"
  type        = number
}

variable "target_group_protocol" {
  description = "Target group protocol"
  type        = string
}

variable "target_type" {
  description = "Target group target type"
  type        = string
}

variable "health_check_path" {
  description = "Health check path"
  type        = string
}

variable "health_check_protocol" {
  description = "Health check protocol"
  type        = string
}

variable "health_check_matcher" {
  description = "Health check matcher"
  type        = string
}

variable "health_check_interval" {
  description = "Health check interval"
  type        = number
}

variable "health_check_timeout" {
  description = "Health check timeout"
  type        = number
}

variable "health_check_healthy_threshold" {
  description = "Healthy threshold"
  type        = number
}

variable "health_check_unhealthy_threshold" {
  description = "Unhealthy threshold"
  type        = number
}

variable "certificate_arn" {
  description = "ACM certificate ARN"
  type        = string
}

variable "ssl_policy" {
  description = "SSL policy"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
}