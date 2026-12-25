locals {
  default_role_map = {
    ADMIN = "roles/bigquery.admin"
    WRITE = "roles/bigquery.dataEditor"
    READ  = "roles/bigquery.dataViewer"
  }

  role_map = merge(
    local.default_role_map,
    { for k, v in var.custom_role_map : upper(k) => v }
  )

  access_bindings = distinct(flatten([
    for entry in var.access : [
      for role_key, members in entry : [
        for raw_member in members : {
          role_key = upper(role_key)
          role     = local.role_map[upper(role_key)]
          member = (
            startswith(raw_member, "serviceAccount:") || startswith(raw_member, "group:")
            ? raw_member
            : (
              endswith(lower(raw_member), ".gserviceaccount.com")
              ? "serviceAccount:${raw_member}"
              : "group:${raw_member}"
            )
          )
        }
      ]
    ]
  ]))

  iam_member_map = {
    for b in local.access_bindings :
    "${b.role_key}|${b.member}" => b
  }
}

resource "google_bigquery_dataset_iam_member" "access" {
  for_each = local.iam_member_map

  project    = var.project_id
  dataset_id = google_bigquery_dataset.this.dataset_id
  role       = each.value.role
  member     = each.value.member
}
