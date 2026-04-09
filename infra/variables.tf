variable "environment" {
  description = "Environment name, for example dev, prod, or dr"
  type        = string
}

variable "aws_region" {
  description = "Primary AWS region for the environment"
  type        = string
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "availability_zones" {
  description = "Availability zones to use for the VPC module"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
}

variable "security_ingress_rules" {
  description = "Ingress rules for the base security group"
  type = list(object({
    description = optional(string)
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "security_egress_rules" {
  description = "Egress rules for the base security group"
  type = list(object({
    description = optional(string)
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "remote_state_bucket" {
  description = "Remote state bucket name for future use"
  type        = string
}

variable "remote_state_key" {
  description = "Remote state object key for future use"
  type        = string
}

variable "remote_state_region" {
  description = "Remote state bucket region for future use"
  type        = string
}

variable "remote_state_lock_table" {
  description = "Remote state DynamoDB lock table name for future use"
  type        = string
}
variable "alb_allowed_cidr_blocks" {
  description = "CIDR blocks allowed to access the ALB"
  type        = list(string)
}

variable "alb_target_group_port" {
  description = "Target group port"
  type        = number
}

variable "alb_target_group_protocol" {
  description = "Target group protocol"
  type        = string
}

variable "alb_target_type" {
  description = "Target group target type"
  type        = string
}

variable "alb_health_check_path" {
  description = "Health check path"
  type        = string
}

variable "alb_health_check_protocol" {
  description = "Health check protocol"
  type        = string
}

variable "alb_health_check_matcher" {
  description = "Health check matcher"
  type        = string
}

variable "alb_health_check_interval" {
  description = "Health check interval"
  type        = number
}

variable "alb_health_check_timeout" {
  description = "Health check timeout"
  type        = number
}

variable "alb_health_check_healthy_threshold" {
  description = "Healthy threshold"
  type        = number
}

variable "alb_health_check_unhealthy_threshold" {
  description = "Unhealthy threshold"
  type        = number
}

variable "alb_certificate_arn" {
  description = "ACM certificate ARN"
  type        = string
}

variable "alb_ssl_policy" {
  description = "SSL policy"
  type        = string
}
variable "route53_zone_name" {
  description = "Route 53 hosted zone name"
  type        = string
}

variable "route53_record_name" {
  description = "Route 53 record name"
  type        = string
}

variable "route53_dr_fqdn" {
  description = "DR endpoint FQDN"
  type        = string
}

variable "route53_health_check_port" {
  description = "Route 53 health check port"
  type        = number
}

variable "route53_health_check_type" {
  description = "Route 53 health check type"
  type        = string
}

variable "route53_health_check_path" {
  description = "Route 53 health check path"
  type        = string
}

variable "route53_health_check_request_interval" {
  description = "Route 53 health check request interval"
  type        = number
}

variable "route53_health_check_failure_threshold" {
  description = "Route 53 health check failure threshold"
  type        = number
}

variable "route53_dr_alias_name" {
  description = "DR alias DNS name"
  type        = string
}

variable "route53_dr_alias_zone_id" {
  description = "DR alias hosted zone ID"
  type        = string
}

variable "lambda_test_handler" {
  description = "Lambda test handler"
  type        = string
}

variable "lambda_test_runtime" {
  description = "Lambda test runtime"
  type        = string
}

variable "lambda_test_filename" {
  description = "Lambda test deployment package"
  type        = string
}

variable "lambda_test_timeout" {
  description = "Lambda test timeout"
  type        = number
}

variable "lambda_test_memory_size" {
  description = "Lambda test memory size"
  type        = number
}

variable "lambda_test_primary_url" {
  description = "Primary URL for Lambda test"
  type        = string
}

variable "lambda_test_dr_url" {
  description = "DR URL for Lambda test"
  type        = string
}

variable "lambda_test_wait_seconds" {
  description = "Wait time between checks"
  type        = number
}

variable "failover_schedule_expression" {
  description = "Schedule expression for monthly DR test"
  type        = string
}
variable "route53_health_check_protocol" {
  description = "Route 53 health check protocol"
  type        = string
}