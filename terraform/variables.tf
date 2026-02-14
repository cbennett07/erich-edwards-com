variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "erich-edwards-com"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "domain_name" {
  description = "Primary domain name for the site"
  type        = string
  default     = "erichedwards.com"
}

variable "alt_domain_name" {
  description = "Alternate domain name for the site"
  type        = string
  default     = "erich-edwards.com"
}
