output "autoscaling_group_name" {
  description = "Autoscaling group name"
  value       = aws_autoscaling_group.this.name
}

output "autoscaling_group_arn" {
  description = "Autoscaling group ARN"
  value       = aws_autoscaling_group.this.arn
}