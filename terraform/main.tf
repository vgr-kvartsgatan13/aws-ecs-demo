module "vpc" {
  source = "./vpc"

  project_name = var.project_name
  aws_region   = var.aws_region
}

module "ecs" {
  source = "./ecs"

  project_name   = var.project_name
  aws_region     = var.aws_region

  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets
}

module "alb" {
  source = "./alb"

  project_name   = var.project_name
  aws_region     = var.aws_region

  vpc_id          = module.vpc.vpc_id
  public_subnets  = module.vpc.public_subnets
  private_subnets = module.vpc.private_subnets

  ecs_cluster_name      = module.ecs.ecs_cluster_name
  ecs_execution_role_arn = module.ecs.ecs_execution_role_arn
  ecr_repository_url     = module.ecs.ecr_repository_url
}