output "cluster_name" {
  description = "ECS cluster name"
  value       = module.cluster.cluster_name
}

output "cluster_arn" {
  description = "ECS cluster ARN"
  value       = module.cluster.cluster_arn
}

output "ec2_role_name" {
  description = "Name of the EC2 IAM role"
  value       = module.iam.ec2_role_name
}

output "ec2_instance_profile_name" {
  description = "Name of the EC2 instance profile"
  value       = module.iam.ec2_instance_profile_name
}

output "ec2_instance_profile_arn" {
  description = "ARN of the EC2 instance profile"
  value       = module.iam.ec2_instance_profile_arn
}

output "launch_template_id" {
  description = "Launch template ID"
  value       = module.launch_template.launch_template_id
}

output "launch_template_name" {
  description = "Launch template name"
  value       = module.launch_template.launch_template_name
}

output "autoscaling_group_name" {
  description = "Autoscaling group name"
  value       = module.auto_scaling.autoscaling_group_name
}

output "autoscaling_group_arn" {
  description = "Autoscaling group ARN"
  value       = module.auto_scaling.autoscaling_group_arn
}

output "capacity_provider_name" {
  description = "Capacity provider name"
  value       = module.capacity_provider.capacity_provider_name
}

output "log_group_name" {
  description = "CloudWatch log group name"
  value       = module.cloudwatch.log_group_name
}