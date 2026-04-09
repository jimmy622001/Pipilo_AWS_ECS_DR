variable "aws_region" {
  description = "AWS region for the ECS stack"
  type        = string
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}

variable "environment" {
  description = "Environment name, for example dev, prod, or dr"
  type        = string
}

variable "resource_prefix" {
  description = "Prefix used for ECS resource names"
  type        = string
}

variable "enable_container_insights" {
  description = "Whether ECS container insights should be enabled"
  type        = bool
  default     = true
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
}

variable "security_group_ids" {
  description = "Security group IDs for ECS instances"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for the ECS ASG"
  type        = list(string)
}

variable "max_size" {
  description = "Maximum number of ECS instances"
  type        = number
}

variable "min_size" {
  description = "Minimum number of ECS instances"
  type        = number
}

variable "desired_capacity" {
  description = "Desired number of ECS instances"
  type        = number
}

variable "maximum_scaling_step_size" {
  description = "Maximum scaling step size"
  type        = number
}

variable "minimum_scaling_step_size" {
  description = "Minimum scaling step size"
  type        = number
}

variable "target_capacity" {
  description = "Target capacity percentage"
  type        = number
}

variable "log_retention_in_days" {
  description = "CloudWatch log retention in days"
  type        = number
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