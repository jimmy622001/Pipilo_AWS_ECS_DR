variable "environment" {
  description = "Environment name"
  type        = string
}

variable "zone_name" {
  description = "Route 53 hosted zone name"
  type        = string
}

variable "record_name" {
  description = "DNS record name"
  type        = string
}

variable "primary_fqdn" {
  description = "Primary endpoint FQDN for health check"
  type        = string
}

variable "dr_fqdn" {
  description = "DR endpoint FQDN for health check"
  type        = string
}

variable "health_check_port" {
  description = "Port used for Route 53 health checks"
  type        = number
}

variable "health_check_type" {
  description = "Health check type"
  type        = string
}

variable "health_check_path" {
  description = "Path used for Route 53 health checks"
  type        = string
}

variable "health_check_request_interval" {
  description = "Route 53 health check request interval"
  type        = number
}

variable "health_check_failure_threshold" {
  description = "Route 53 health check failure threshold"
  type        = number
}

variable "primary_alias_name" {
  description = "Primary ALB DNS name"
  type        = string
}

variable "primary_alias_zone_id" {
  description = "Primary ALB hosted zone ID"
  type        = string
}

variable "dr_alias_name" {
  description = "DR ALB DNS name"
  type        = string
}

variable "dr_alias_zone_id" {
  description = "DR ALB hosted zone ID"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
}