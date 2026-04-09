variable "environment" {
  description = "Environment name"
  type        = string
}

variable "schedule_expression" {
  description = "EventBridge schedule expression for monthly DR testing"
  type        = string
}

variable "lambda_function_name" {
  description = "Name of the Lambda function used for the DR test"
  type        = string
}

variable "lambda_function_arn" {
  description = "ARN of the Lambda function used for the DR test"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
}