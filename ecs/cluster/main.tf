resource "aws_ecs_cluster" "this" {
  name = "${var.resource_prefix}-${var.environment}"

  setting {
    name  = "containerInsights"
    value = var.enable_container_insights ? "enabled" : "disabled"
  }

  tags = merge(var.tags,
  {
    Name = "${var.resource_prefix}-${var.environment}"
  })
}