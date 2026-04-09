output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = module.vpc.private_subnet_ids
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = module.vpc.internet_gateway_id
}

output "nat_gateway_id" {
  description = "ID of the NAT Gateway"
  value       = module.vpc.nat_gateway_id
}

output "security_group_id" {
  description = "ID of the base security group"
  value       = module.security.security_group_id
}

output "ec2_role_name" {
  description = "Name of the EC2 IAM role"
  value       = module.iam.ec2_role_name
}

output "ec2_instance_profile_name" {
  description = "Name of the EC2 instance profile"
  value       = module.iam.ec2_instance_profile_name
}

output "lambda_role_name" {
  description = "Name of the Lambda IAM role"
  value       = module.iam.lambda_role_name
}

output "ecs_task_role_name" {
  description = "Name of the ECS task role"
  value       = module.iam.ecs_task_role_name
}

output "ecs_execution_role_name" {
  description = "Name of the ECS execution role"
  value       = module.iam.ecs_execution_role_name
}

output "alb_dns_name" {
  description = "DNS name of the ALB"
  value       = module.alb.alb_dns_name
}

output "alb_zone_id" {
  description = "Hosted zone ID of the ALB"
  value       = module.alb.alb_zone_id
}

output "hosted_zone_id" {
  description = "Route 53 hosted zone ID"
  value       = module.dns.hosted_zone_id
}

output "lambda_function_name" {
  description = "Lambda function name"
  value       = module.lambda_test.lambda_function_name
}

output "lambda_function_arn" {
  description = "Lambda function ARN"
  value       = module.lambda_test.lambda_function_arn
}