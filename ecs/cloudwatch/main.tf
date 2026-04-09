resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/${var.environment}"
  retention_in_days = var.retention_in_days

  tags = merge(var.tags, {
    Name = "/ecs/${var.environment}"
  })
}