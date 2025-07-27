resource "aws_route53_record" "frontend_alias" {
  zone_id = var.zone_id
  name    = "frontend.${var.domain_name}"
  type    = "A"

  alias {
    name                   = var.name
    zone_id                = var.hosted_zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "backend1_alias" {
  zone_id = var.zone_id
  name    = "${var.backend1_subdomain}.${var.domain_name}"
  type    = "A"

  alias {
    name                   = var.alb_domain_name
    zone_id                = var.alb_zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "backend2_alias" {
  zone_id = var.zone_id
  name    = "${var.backend2_subdomain}.${var.domain_name}"
  type    = "A"

  alias {
    name                   = var.alb_domain_name
    zone_id                = var.alb_zone_id
    evaluate_target_health = true
  }
}
