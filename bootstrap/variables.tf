variable "aws_region" {
  description = "AWS region to create the state bucket and lock table in"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short name used to namespace resources for this project"
  type        = string
  default     = "infra-automation"
}
