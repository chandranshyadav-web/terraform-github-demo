variable "resource_group_name" {
  description = "Azure Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure deployment location"
  type        = string

  validation {
    condition = contains(
      ["Central India", "East US"],
      var.location
    )
    error_message = "Location must be Central India or East US."
  }
}

variable "storage_account_name" {
  description = "Globally unique Storage Account name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
