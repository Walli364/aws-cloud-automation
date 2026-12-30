variable "aws_region" {
  description = "Primary region for VPC and EC2"
  type        = string
  default     = "eu-north-1"
}

# variable "instance_type" {
#   description = "Free Tier eligible EC2 instance type"
#   type        = string
#   default     = "t3.micro"
# }

# variable "key_name" {
#   description = "Existing AWS EC2 Key Pair name for SSH"
#   type        = string
# }

variable "public_subnets" {
  type = map(string)
  default = {
    "eu-north-1a" = "10.0.1.0/24"
    "eu-north-1b" = "10.0.2.0/24"
  }
}

variable "private_subnets" {
  type = map(string)
  default = {
    "eu-north-1a" = "10.0.11.0/24"
    "eu-north-1b" = "10.0.12.0/24"
  }
}

variable "azs" {
  type        = list(string)
  description = "Availability Zones"
  default     = ["eu-north-1a", "eu-north-1b"]
}

