output "capacity_provider_name" {
  description = "Capacity provider name"
  value       = aws_ecs_capacity_provider.this.name
}