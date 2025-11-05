variable "project_name" {
  type        = string
  description = "Project name prefix for resources"
}

variable "aws_region" {
  type        = string
  description = "AWS region"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where ECS will run"
}

variable "private_subnets" {
  type        = list(string)
  description = "Private subnets for ECS tasks"
}