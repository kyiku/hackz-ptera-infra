variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-northeast-1"
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "hackz-ptera"
}

variable "environment" {
  description = "Environment (prod/dev)"
  type        = string
  default     = "prod"
}

# VPC
variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

# ECS
variable "ecs_cpu" {
  description = "ECS task CPU units"
  type        = number
  default     = 256 # 0.25 vCPU
}

variable "ecs_memory" {
  description = "ECS task memory (MB)"
  type        = number
  default     = 512
}

variable "ecs_desired_count" {
  description = "ECS service desired count"
  type        = number
  default     = 1
}

# Container
variable "container_port" {
  description = "Container port"
  type        = number
  default     = 8080
}

# ALB
variable "alb_idle_timeout" {
  description = "ALB idle timeout for WebSocket (seconds)"
  type        = number
  default     = 300
}
