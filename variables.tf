variable "project_name" {
  description = "The name of the project, used for naming resources."
  type        = string
  default = "expense"
  
}

variable "environment" {
  description = "The environment for the resources (e.g., dev, prod)."
  type        = string
  default     = "dev"
  
}

variable "cidr_block" {
  description = "The CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
  
}

variable "common_tags" {
  description = "A map of tags to assign to all resources."
  type        = map(string)
  default     = {
    Project         = "expense"
    Environment     = "dev"
    Terraform       = "true"
  }
  
}
variable "vpc_tags" {
    default = {
        Purpose = "assignment"
    }
}