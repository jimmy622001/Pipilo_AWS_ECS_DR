module "vpc" {
  source = "./modules/networking/vpc"

  environment          = var.environment
  vpc_cidr_block       = var.vpc_cidr_block
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  tags                 = var.tags
}

module "security" {
  source = "./modules/security"

  environment   = var.environment
  vpc_id        = module.vpc.vpc_id
  ingress_rules = var.security_ingress_rules
  egress_rules  = var.security_egress_rules
  tags          = var.tags
}

module "iam" {
  source = "./modules/iam"

  environment = var.environment
  tags        = var.tags
}

module "alb" {
  source = "./modules/networking/alb"

  environment                      = var.environment
  vpc_id                           = module.vpc.vpc_id
  public_subnet_ids                = module.vpc.public_subnet_ids
  allowed_cidr_blocks              = var.alb_allowed_cidr_blocks
  target_group_port                = var.alb_target_group_port
  target_group_protocol            = var.alb_target_group_protocol
  target_type                      = var.alb_target_type
  health_check_path                = var.alb_health_check_path
  health_check_protocol            = var.alb_health_check_protocol
  health_check_matcher             = var.alb_health_check_matcher
  health_check_interval            = var.alb_health_check_interval
  health_check_timeout             = var.alb_health_check_timeout
  health_check_healthy_threshold   = var.alb_health_check_healthy_threshold
  health_check_unhealthy_threshold = var.alb_health_check_unhealthy_threshold
  certificate_arn                  = var.alb_certificate_arn
  ssl_policy                       = var.alb_ssl_policy
  tags                             = var.tags
}

module "dns" {
  source = "./modules/networking/dns"

  environment                    = var.environment
  zone_name                      = var.route53_zone_name
  record_name                    = var.route53_record_name
  primary_fqdn                   = module.alb.alb_dns_name
  dr_fqdn                        = var.route53_dr_fqdn
  health_check_port              = var.route53_health_check_port
  health_check_type              = var.route53_health_check_type
  health_check_path              = var.route53_health_check_path
  health_check_request_interval  = var.route53_health_check_request_interval
  health_check_failure_threshold = var.route53_health_check_failure_threshold
  primary_alias_name             = module.alb.alb_dns_name
  primary_alias_zone_id          = module.alb.alb_zone_id
  dr_alias_name                  = var.route53_dr_alias_name
  dr_alias_zone_id               = var.route53_dr_alias_zone_id
  tags                           = var.tags
}

module "lambda_test" {
  source = "./modules/networking/lambda-test"

  environment           = var.environment
  handler               = var.lambda_test_handler
  runtime               = var.lambda_test_runtime
  filename              = var.lambda_test_filename
  timeout               = var.lambda_test_timeout
  memory_size           = var.lambda_test_memory_size
  primary_url           = var.lambda_test_primary_url
  dr_url                = var.lambda_test_dr_url
  health_check_path     = var.route53_health_check_path
  health_check_protocol = var.route53_health_check_protocol
  wait_seconds          = var.lambda_test_wait_seconds
  tags                  = var.tags
}

module "failover" {
  source = "./modules/networking/failover"

  environment          = var.environment
  schedule_expression  = var.failover_schedule_expression
  lambda_function_name = module.lambda_test.lambda_function_name
  lambda_function_arn  = module.lambda_test.lambda_function_arn
  tags                 = var.tags
}