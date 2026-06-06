terraform {
  backend "gcs" {
    # Replace with your actual bucket name from Step 4
    bucket = "f-state-sai432"
    prefix = "sa-iam/state"
  }
}