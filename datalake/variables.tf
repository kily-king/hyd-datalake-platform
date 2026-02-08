variable "environment" {
  description = "Environment name (e.g., personal, hyderabad, qa, prod)"
  type        = string

  validation {
    condition     = length(var.environment) > 0
    error_message = "environment must not be empty."
  }
}

variable "region" {
  description = "AWS region where resources will be deployed (e.g., ap-south-1)"
  type        = string

  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-\\d$", var.region))
    error_message = "region must be a valid AWS region (e.g., ap-south-1)."
  }
}

variable "program" {
  description = "Program or platform owning the data lake (e.g., internal, compute)"
  type        = string

  validation {
    condition     = length(var.program) > 0
    error_message = "program must not be empty."
  }
}

variable "account_id" {
  description = "AWS account ID where the data lake is deployed"
  type        = string

  validation {
    condition     = can(regex("^\\d{12}$", var.account_id))
    error_message = "account_id must be a valid 12-digit AWS account ID."
  }
}

variable "project_name" {
  description = "Project name used for logical grouping or future expansion"
  type        = string

  validation {
    condition     = length(var.project_name) > 0
    error_message = "project_name must not be empty."
  }
}

variable "business" {
  description = "Business or domain identifier (used only for tagging or metadata)"
  type        = string

  validation {
    condition     = length(var.business) > 0
    error_message = "business must not be empty."
  }
}
