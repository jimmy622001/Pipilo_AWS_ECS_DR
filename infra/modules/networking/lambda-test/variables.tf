variable "environment" {
  description = "Environment name"
  type        = string
}

variable "handler" {
  description = "Lambda handler"
  type        = string
}

variable "runtime" {
  description = "Lambda runtime"
  type        = string
}

variable "filename" {
  description = "Path to the Lambda deployment package"
  type        = string
}

variable "timeout" {
  description = "Lambda timeout in seconds"
  type        = number
}

variable "memory_size" {
  description = "Lambda memory size in MB"
  type        = number
}

variable "primary_url" {
  description = "Primary endpoint URL or DNS name"
  type        = string
}

variable "dr_url" {
  description = "DR endpoint URL or DNS name"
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

variable "wait_seconds" {
  description = "Wait time between checks"
  type        = number
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
}