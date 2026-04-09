variable "environment" {
  description = "Environment name, for example dev, prod, or dr"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC this security group belongs to"
  type        = string
}

variable "ingress_rules" {
  description = "List of ingress rules for the security group"
  type = list(object({
    description = optional(string)
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "egress_rules" {
  description = "List of egress rules for the security group"
  type = list(object({
    description = optional(string)
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}