output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc_core.vpc_id
}

output "public_subnets" {
  description = "List of public subnet IDs"
  value       = module.vpc_core.public_subnets
}

output "private_subnets" {
  description = "List of private subnet IDs"
  value       = module.vpc_core.private_subnets
}