output "public_alb_dns" {
  value = module.public_alb.dns_name
}

output "internal_alb_dns" {
  value = module.internal_alb.dns_name
}

output "rds_endpoint" {
  value = module.rds.endpoint
}
