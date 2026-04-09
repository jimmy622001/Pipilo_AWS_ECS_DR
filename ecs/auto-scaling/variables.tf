variable "environment" {
  description = "Environment name, for example dev, prod, or dr"
  type        = string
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

variable "private_subnet_ids" {
  description = "Private subnet IDs for the ASG"
  type        = list(string)
}

variable "launch_template_id" {
  description = "Launch template ID"
  type        = string
}