# BigQuery Dataset

Creates a Google BigQuery dataset with optional non-authoritative IAM member bindings.

Run `terraform-docs` with `.github/docs/.terraform-docs.yml` to regenerate this README.

<!-- BEGIN_TF_DOCS -->

# BigQuery Dataset

Creates a Google BigQuery dataset with optional non-authoritative IAM member bindings.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_dataset_id"></a> [dataset\_id](#input\_dataset\_id) | The BigQuery dataset ID. | `string` | n/a | yes |
| <a name="input_project_id"></a> [project\_id](#input\_project\_id) | The GCP project ID in which to create the BigQuery dataset. | `string` | n/a | yes |
| <a name="input_access"></a> [access](#input\_access) | List of maps from logical roles (ADMIN, WRITE, READ) to Google Group or Service Account emails. | `list(map(list(string)))` | `[]` | no |
| <a name="input_custom_role_map"></a> [custom\_role\_map](#input\_custom\_role\_map) | Optional logical-role overrides or additions (for example, ADMIN or WRITE). | `map(string)` | `{}` | no |
| <a name="input_default_partition_expiration_ms"></a> [default\_partition\_expiration\_ms](#input\_default\_partition\_expiration\_ms) | The default partition expiration, in milliseconds. | `number` | `null` | no |
| <a name="input_default_table_expiration_ms"></a> [default\_table\_expiration\_ms](#input\_default\_table\_expiration\_ms) | The default lifetime, in milliseconds, for newly created tables. | `number` | `null` | no |
| <a name="input_delete_contents_on_destroy"></a> [delete\_contents\_on\_destroy](#input\_delete\_contents\_on\_destroy) | Whether to delete all tables in the dataset when destroying the dataset. | `bool` | `false` | no |
| <a name="input_deletion_policy"></a> [deletion\_policy](#input\_deletion\_policy) | Dataset destruction behavior: DELETE removes the dataset and contents, ABANDON leaves it undeleted, and PREVENT blocks destruction. | `string` | `"DELETE"` | no |
| <a name="input_description"></a> [description](#input\_description) | A description for the dataset. | `string` | `null` | no |
| <a name="input_friendly_name"></a> [friendly\_name](#input\_friendly\_name) | A descriptive name for the dataset. | `string` | `null` | no |
| <a name="input_kms_key_name"></a> [kms\_key\_name](#input\_kms\_key\_name) | The full Cloud KMS CryptoKey resource ID used to encrypt the dataset. | `string` | `null` | no |
| <a name="input_labels"></a> [labels](#input\_labels) | A map of labels to apply to the dataset. | `map(string)` | `{}` | no |
| <a name="input_location"></a> [location](#input\_location) | The geographic location for the dataset. | `string` | `"US"` | no |
| <a name="input_resource_tags"></a> [resource\_tags](#input\_resource\_tags) | A map of resource tags to apply to the dataset. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_creation_time"></a> [creation\_time](#output\_creation\_time) | The dataset creation time. |
| <a name="output_dataset_id"></a> [dataset\_id](#output\_dataset\_id) | The BigQuery dataset ID. |
| <a name="output_dataset_name"></a> [dataset\_name](#output\_dataset\_name) | The full BigQuery dataset name. |
| <a name="output_etag"></a> [etag](#output\_etag) | The ETag for the dataset. |
| <a name="output_last_modified_time"></a> [last\_modified\_time](#output\_last\_modified\_time) | The last modification time of the dataset. |
| <a name="output_location"></a> [location](#output\_location) | The geographic location of the dataset. |
| <a name="output_self_link"></a> [self\_link](#output\_self\_link) | The self link for the dataset. |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_google"></a> [google](#provider\_google) | >= 5.2.0 |
| <a name="provider_terraform"></a> [terraform](#provider\_terraform) | n/a |

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_google"></a> [google](#requirement\_google) | >= 5.2.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [google_bigquery_dataset.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/bigquery_dataset) | resource |
| [google_bigquery_dataset_iam_member.access](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/bigquery_dataset_iam_member) | resource |
| [terraform_data.validate_dataset_inputs](https://registry.terraform.io/providers/hashicorp/terraform/latest/docs/resources/data) | resource |

## IAM

The `access` input accepts logical roles mapped to Google Groups or Service Accounts. The default mappings are `ADMIN` -> `roles/bigquery.admin`, `WRITE` -> `roles/bigquery.dataEditor`, and `READ` -> `roles/bigquery.dataViewer`.

Bindings use `google_bigquery_dataset_iam_member`, preserving existing IAM members outside this module.

## Example

See `examples/basic` for a working module invocation.
<!-- END_TF_DOCS -->