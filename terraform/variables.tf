variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Name of the S3 bucket (must be globally unique)"
  type        = string
  default     = "ansh-portfolio-site-2025" 
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "state_bucket_name" {
  description = "Name of the S3 bucket for Terraform state"
  type        = string
  default     = "my-portfolio-terraform-state-anshp-cloudlocation"  
}