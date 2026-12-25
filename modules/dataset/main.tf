resource "google_bigquery_dataset" "this" {
  project       = var.project_id
  dataset_id    = var.dataset_id
  location      = var.location
  friendly_name = var.friendly_name
  description   = var.description

  labels                          = var.labels
  resource_tags                   = var.resource_tags
  default_table_expiration_ms     = var.default_table_expiration_ms
  default_partition_expiration_ms = var.default_partition_expiration_ms

  delete_contents_on_destroy = var.delete_contents_on_destroy
  deletion_policy            = upper(var.deletion_policy)

  dynamic "default_encryption_configuration" {
    for_each = var.kms_key_name == null ? [] : [var.kms_key_name]
    content {
      kms_key_name = default_encryption_configuration.value
    }
  }
}
