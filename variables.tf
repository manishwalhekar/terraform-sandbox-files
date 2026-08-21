variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "uat", "prod"], var.environment)
    error_message = "Environment must be dev, uat, or prod."
  }
}


variable "applications" {
  type = map(object({
    port    = number
    domain  = string
    enabled = bool
  }))

  default = {
    angular = {
      port    = 4200
      domain  = "angular.example.com"
      enabled = true
    }

    react = {
      port    = 3000
      domain  = "react.example.com"
      enabled = true
    }
  }
}