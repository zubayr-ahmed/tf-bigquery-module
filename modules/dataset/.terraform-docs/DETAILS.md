## IAM

The `access` input accepts logical roles mapped to Google Groups or Service Accounts. The default mappings are `ADMIN` -> `roles/bigquery.admin`, `WRITE` -> `roles/bigquery.dataEditor`, and `READ` -> `roles/bigquery.dataViewer`.

Bindings use `google_bigquery_dataset_iam_member`, preserving existing IAM members outside this module.
