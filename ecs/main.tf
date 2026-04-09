module "cluster" {
  source = "./cluster"

  environment               = var.environment
  resource_prefix           = var.resource_prefix
  enable_container_insights = var.enable_container_insights
  tags                      = var.tags
}

module "iam" {
  source = "./iam"

  environment = var.environment
  tags        = var.tags
}

module "launch_template" {
  source = "./launch-template"

  environment          = var.environment
  ecs_cluster_name     = module.cluster.cluster_name
  instance_type        = var.instance_type
  key_name             = var.key_name
  security_group_ids   = var.security_group_ids
  instance_profile_arn = module.iam.ec2_instance_profile_arn
  tags                 = var.tags
}

module "auto_scaling" {
  source = "./auto-scaling"

  environment        = var.environment
  max_size           = var.max_size
  min_size           = var.min_size
  desired_capacity   = var.desired_capacity
  private_subnet_ids = var.private_subnet_ids
  launch_template_id = module.launch_template.launch_template_id
}

module "capacity_provider" {
  source = "./capacity-provider"

  environment               = var.environment
  cluster_name              = module.cluster.cluster_name
  autoscaling_group_arn     = module.auto_scaling.autoscaling_group_arn
  maximum_scaling_step_size = var.maximum_scaling_step_size
  minimum_scaling_step_size = var.minimum_scaling_step_size
  target_capacity           = var.target_capacity
}

module "cloudwatch" {
  source = "./cloudwatch"

  environment       = var.environment
  retention_in_days = var.log_retention_in_days
  tags              = var.tags
}