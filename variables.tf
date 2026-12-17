variable "region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Name prefix applied to all resources."
  type        = string
  default     = "vpc-demo"
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC. Subnets are carved out of it with 8 extra prefix bits (a /16 gives /24 subnets)."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr)) && try(tonumber(split("/", var.vpc_cidr)[1]) >= 16 && tonumber(split("/", var.vpc_cidr)[1]) <= 20, false)
    error_message = "vpc_cidr must be a valid IPv4 CIDR block between /16 and /20."
  }
}

variable "az_count" {
  description = "Number of availability zones to span. Each gets one public and one private subnet."
  type        = number
  default     = 2

  validation {
    condition     = contains([1, 2, 3], var.az_count)
    error_message = "az_count must be 1, 2 or 3."
  }
}

variable "enable_nat_gateway" {
  description = "Create a single NAT gateway so private subnets can reach the internet. Billed hourly, so off by default."
  type        = bool
  default     = false
}

variable "allowed_https_cidrs" {
  description = "IPv4 CIDR blocks allowed to reach the security group on TCP 443. Empty means no inbound access at all."
  type        = set(string)
  default     = []

  validation {
    condition     = alltrue([for cidr in var.allowed_https_cidrs : can(cidrnetmask(cidr)) && !endswith(cidr, "/0")])
    error_message = "allowed_https_cidrs must contain valid IPv4 CIDR blocks and must not be open to the whole internet (/0)."
  }
}
