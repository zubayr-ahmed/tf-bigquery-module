# Terraform Google BigQuery

Terraform modules for managing Google BigQuery resources.

## Modules

- [`modules/dataset`](modules/dataset) - Creates a BigQuery dataset and optional non-authoritative IAM member bindings.

## Requirements

- Terraform >= 1.5.0
- Google Cloud provider >= 5.2.0
- Google Cloud credentials and an active project

## Releases

Update `version.txt` with an unused semantic version (for example, `v1.2.3`) and merge the change to `main` to create a GitHub Release. The release workflow fails if the version tag already exists.
