variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "subnet_ids" {
  description = "Private subnets of the shop VPC"
  type        = list(string)
}
