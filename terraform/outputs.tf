# --- VPC outputs (fanns redan) ---
output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.vpc.public_subnets
}

output "private_subnets" {
  value = module.vpc.private_subnets
}

# --- ECS outputs (nytt) ---
output "ecr_repository_url" {
  value = module.ecs.ecr_repository_url
}

output "ecs_cluster_name" {
  value = module.ecs.ecs_cluster_name
}

output "ecs_execution_role_arn" {
  value = module.ecs.ecs_execution_role_arn
}

output "acm_validation_record" {
  value = module.alb.acm_validation_record
}