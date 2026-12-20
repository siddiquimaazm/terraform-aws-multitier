output "vpc_id"               { value = module.vpc.vpc_id }
output "alb_dns_name"         { value = module.alb.alb_dns_name }
output "private_instance_ids" { value = module.compute.private_instance_ids }
