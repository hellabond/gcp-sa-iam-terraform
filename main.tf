# ── Resource 1: Create the Service Account ────────────────────
resource "google_service_account" "app_sa" {
  account_id   = var.service_account_id
  display_name = var.service_account_display_name
  description  = var.service_account_description
  project      = var.project_id
}
# After apply, this creates:
# app-service-account@YOUR_PROJECT.iam.gserviceaccount.com

# ── Resource 2: Assign IAM roles to the SA ─────────────────────
# for_each loops through every role in the roles list
resource "google_project_iam_member" "sa_roles" {
  for_each = toset(var.roles)

  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.app_sa.email}"
}
# After apply, this creates 3 bindings:
# app-service-account@... → roles/storage.objectViewer