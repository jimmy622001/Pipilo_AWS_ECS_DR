variable "environment" {
  description = "Environment name, for example dev, prod, or dr"
  type        = string
}

variable "cluster_name" {
  description = "ECS cluster name"
  type        = string
}

variable "autoscaling_group_arn" {
  description = "Autoscaling group ARN"
  type        = string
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