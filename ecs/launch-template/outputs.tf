output "launch_template_id" {
  description = "Launch template ID"
  value       = aws_launch_template.this.id
}

output "launch_template_name" {
  description = "Launch template name"
  value       = aws_launch_template.this.name
}

output "launch_template_latest_version" {
  description = "Latest launch template version"
  value       = aws_launch_template.this.latest_version
}