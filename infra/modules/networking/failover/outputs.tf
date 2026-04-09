output "monthly_dr_test_rule_name" {
  description = "Name of the monthly DR test EventBridge rule"
  value       = aws_cloudwatch_event_rule.monthly_dr_test.name
}

output "monthly_dr_test_rule_arn" {
  description = "ARN of the monthly DR test EventBridge rule"
  value       = aws_cloudwatch_event_rule.monthly_dr_test.arn
}