output "service_account_email" {
  description = "Full email of the created service account"
  value       = google_service_account.app_sa.email
}

output "service_account_name" {
  description = "Full resource name"
  value       = google_service_account.app_sa.name
}

output "assigned_roles" {
  description = "Roles assigned to the service account"
  value       = var.roles
}