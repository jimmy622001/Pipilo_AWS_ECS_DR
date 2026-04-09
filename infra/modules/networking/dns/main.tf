resource "aws_route53_zone" "this" {
  name = var.zone_name

  tags = merge(var.tags, {
    Name = "${var.environment}-zone"
  })
}

resource "aws_route53_health_check" "primary" {
  fqdn              = var.primary_fqdn
  port              = var.health_check_port
  type              = var.health_check_type
  resource_path     = var.health_check_path
  request_interval  = var.health_check_request_interval
  failure_threshold = var.health_check_failure_threshold

  tags = merge(var.tags, {
    Name = "${var.environment}-primary-health-check"
  })
}

resource "aws_route53_health_check" "dr" {
  fqdn              = var.dr_fqdn
  port              = var.health_check_port
  type              = var.health_check_type
  resource_path     = var.health_check_path
  request_interval  = var.health_check_request_interval
  failure_threshold = var.health_check_failure_threshold

  tags = merge(var.tags, {
    Name = "${var.environment}-dr-health-check"
  })
}

resource "aws_route53_record" "primary" {
  zone_id        = aws_route53_zone.this.zone_id
  name           = var.record_name
  type           = "A"
  set_identifier = "${var.environment}-primary"

  alias {
    name                   = var.primary_alias_name
    zone_id                = var.primary_alias_zone_id
    evaluate_target_health = true
  }

  failover_routing_policy {
    type = "PRIMARY"
  }

  health_check_id = aws_route53_health_check.primary.id
}

resource "aws_route53_record" "dr" {
  zone_id        = aws_route53_zone.this.zone_id
  name           = var.record_name
  type           = "A"
  set_identifier = "${var.environment}-dr"

  alias {
    name                   = var.dr_alias_name
    zone_id                = var.dr_alias_zone_id
    evaluate_target_health = true
  }

  failover_routing_policy {
    type = "SECONDARY"
  }

  health_check_id = aws_route53_health_check.dr.id
}