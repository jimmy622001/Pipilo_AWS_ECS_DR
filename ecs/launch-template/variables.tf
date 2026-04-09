variable "environment" {
  description = "Environment name, for example dev, prod, or dr"
  type        = string
}

variable "ecs_cluster_name" {
  description = "Name of the ECS cluster"
  type        = string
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
  description = "Security group IDs to attach to the launch template"
  type        = list(string)
}

variable "instance_profile_arn" {
  description = "ARN of the EC2 instance profile"
  type        = string
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}