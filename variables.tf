
variable "aws_region" {
  description = "AWS Region"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR Block"
  type        = string
}

variable "vpc_name" {
  description = "VPC Name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}
