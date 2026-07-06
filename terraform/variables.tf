variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short name used to namespace and tag all resources"
  type        = string
  default     = "infra-automation"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the public (web/app tier) subnets, one per AZ"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for the private (data tier) subnets, one per AZ"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "instance_count" {
  description = "Number of EC2 instances to create for the app/web tier"
  type        = number
  default     = 5
}

variable "instance_type" {
  description = "EC2 instance type (t3.micro is free-tier eligible)"
  type        = string
  default     = "t3.micro"
}

variable "ssh_public_key_path" {
  description = "Path to the local SSH public key file used to create the AWS key pair"
  type        = string
  default     = "~/.ssh/infra-automation.pub"
}

variable "my_ip_cidr" {
  description = "Your IP address in CIDR form (e.g. 203.0.113.4/32), used to restrict SSH access. Get yours from https://checkip.amazonaws.com"
  type        = string
}

variable "db_engine" {
  description = "RDS engine"
  type        = string
  default     = "mysql"
}

variable "db_instance_class" {
  description = "RDS instance class (db.t3.micro is free-tier eligible)"
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "RDS storage size in GB"
  type        = number
  default     = 20
}

variable "db_name" {
  description = "Initial database name"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Master username for RDS"
  type        = string
  default     = "appadmin"
}

variable "db_password" {
  description = "Master password for RDS (set via TF_VAR_db_password env var, never commit this)"
  type        = string
  sensitive   = true
}

variable "alarm_email" {
  description = "Email address to receive CloudWatch alarm notifications via SNS"
  type        = string
}

variable "cpu_alarm_threshold" {
  description = "CPU utilization percent that triggers an alarm"
  type        = number
  default     = 80
}

variable "disk_alarm_threshold" {
  description = "Disk usage percent that triggers an alarm"
  type        = number
  default     = 80
}
