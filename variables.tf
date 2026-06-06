variable "project_id" {
  description = "Your GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "service_account_id" {
  description = "The ID for the new service account (lowercase, hyphens only)"
  type        = string
}

variable "service_account_display_name" {
  description = "Human-readable name shown in GCP Console"
  type        = string
}

variable "service_account_description" {
  description = "What this service account is used for"
  type        = string
  default     = "Managed by Terraform via Harness pipeline"
}

variable "roles" {
  description = "List of IAM roles to assign to the service account"
  type        = list(string)
}