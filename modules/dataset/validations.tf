resource "terraform_data" "validate_dataset_inputs" {
  lifecycle {
    precondition {
      condition     = !(var.delete_contents_on_destroy && upper(var.deletion_policy) == "PREVENT")
      error_message = "delete_contents_on_destroy and deletion_policy=PREVENT cannot both be enabled."
    }

    precondition {
      condition = alltrue(flatten([
        for entry in var.access : [
          for role_key in keys(entry) : contains(keys(local.role_map), upper(role_key))
        ]
      ]))
      error_message = "Every role key in var.access must be ADMIN, WRITE, READ, or a key defined in var.custom_role_map."
    }
  }
}
