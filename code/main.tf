module "ecs" {
  source                = "./modules/ecs"
  vpc_id                = var.vpc_id
  subnet_ids            = var.subnet_ids
  creator               = var.creator
  secretsmanager_secret = module.rds.secretsmanager_secret
  db_instance_arn       = module.rds.db_instance_arn
  certificate_arn       = var.acm_certificate_arn
  domain_name           = var.domain_name
  logs_name            = var.logs_name
}

module "s3" {
  source                                = "./modules/s3"
  bucket_name                           = var.bucket_name
  cloudfront_origin_access_identity_arn = module.cloudfront.origin_access_arn
  creator                               = var.creator
}

module "cloudwatch" {
  source = "./modules/cloudwatch"
}

module "cloudfront" {
  source                      = "./modules/cloudfront"
  bucket_name                 = module.s3.bucket_name
  bucket_regional_domain_name = module.s3.bucket_regional_domain_name
  alias_name                  = var.alias_name
  acm_certificate_arn         = var.acm_certificate_arn
  creator                     = var.creator
}

data "aws_route53_zone" "selected" {
  name = var.domain_name
}

module "route53" {
  source             = "./modules/route53"
  name               = module.cloudfront.domain_name
  hosted_zone_id     = module.cloudfront.zone_id
  domain_name        = data.aws_route53_zone.selected.name
  zone_id            = data.aws_route53_zone.selected.zone_id
  backend1_subdomain = var.backend1_subdomain
  backend2_subdomain = var.backend2_subdomain
  alb_domain_name    = module.ecs.alb_dns_name
  alb_zone_id        = module.ecs.alb_zone_id
}

module "rds" {
  source              = "./modules/rds"
  subnet_ids          = var.subnet_ids
  vpc_id              = var.vpc_id
  public_subnet       = var.public_subnet
  ecs_sg              = module.ecs.ecs_sg_id
  ecs_to_rds_role_arn = module.ecs.ecs_task_role_arn
}
