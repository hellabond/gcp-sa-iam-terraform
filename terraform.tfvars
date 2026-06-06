project_id = "sai432"    # e.g. "my-project-123456"
region     = "us-central1"

service_account_id           = "app-service-account"
service_account_display_name = "Application Service Account"
service_account_description  = "SA for the app — read storage, write logs"

roles = [
  "roles/storage.objectViewer",   # read files from GCS buckets
  "roles/logging.logWriter",      # write application logs to Cloud Logging
  "roles/monitoring.metricWriter" # write metrics to Cloud Monitoring
]