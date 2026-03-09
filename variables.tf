variable "region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}

variable "project_name" {
  type        = string
  description = "Prefix for resource names"
  default     = "basic-aws-infra"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "allowed_wireguard_ingress_cidr" {
  type        = string
  description = "CIDR allowed to connect to WireGuard UDP 51820 (set to your IP, NOT 0.0.0.0/0 in real usage)"
  default     = "0.0.0.0/0"
}

variable "db_username" {
  type        = string
  description = "RDS master username"
  default     = "appuser"
}

variable "db_password" {
  type        = string
  description = "RDS master password"
  sensitive   = true
}

variable "app_instance_type" {
  type    = string
  default = "t3.small"
}

variable "wg_instance_type" {
  type    = string
  default = "t3.small"
}

variable "key_pair_name" {
  type        = string
  description = "Existing EC2 key pair name for SSH"
}

variable "codecommit_repo_name" {
  type        = string
  default     = "wireguard-users-repo"
}

variable "codebuild_compute_type" {
  type    = string
  default = "BUILD_GENERAL1_SMALL"
}
