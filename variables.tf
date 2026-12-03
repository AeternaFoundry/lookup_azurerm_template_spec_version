variable "template_spec_version_lookup" {
  description = <<EOT
Map of template_spec_version_lookup, attributes below
Required:
    - name
    - resource_group_name
    - version
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    version             = string
  }))
  validation {
    condition = alltrue([
      for k, v in var.template_spec_version_lookup : (
        can(regex("^[\\w\\.\\-\\(\\)]{1,64}$", v.name))
      )
    ])
    error_message = "must only contain alpha-numeric characters, parenthesis, underscores, dashes and periods and be between 1 and 64 characters in length"
  }
  validation {
    condition = alltrue([
      for k, v in var.template_spec_version_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.template_spec_version_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.template_spec_version_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.template_spec_version_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.template_spec_version_lookup : (
        can(regex("^[\\w\\.\\-\\(\\)]{1,64}$", v.version))
      )
    ])
    error_message = "must only contain alpha-numeric characters, parenthesis, underscores, dashes and periods and be between 1 and 64 characters in length"
  }
}

