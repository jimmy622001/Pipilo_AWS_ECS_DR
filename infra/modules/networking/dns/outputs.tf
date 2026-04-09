output "hosted_zone_id" {
  description = "Route 53 hosted zone ID"
  value       = aws_route53_zone.this.zone_id
}

output "hosted_zone_name_servers" {
  description = "Name servers for the hosted zone"
  value       = aws_route53_zone.this.name_servers
}

output "primary_health_check_id" {
  description = "Primary Route 53 health check ID"
  value       = aws_route53_health_check.primary.id
}

output "dr_health_check_id" {
  description = "DR Route 53 health check ID"
  value       = aws_route53_health_check.dr.id
}