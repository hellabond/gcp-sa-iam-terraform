terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

# The "google" provider block tells Terraform:
# - which project to work in
# - which region to use
# - credentials come from environment variable (set in pipeline)
provider "google" {
  project = var.project_id
  region  = var.region
}