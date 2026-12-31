variable "cdn_frontdoor_batch_rule_set_lookup" {
  description = <<EOT
Map of cdn_frontdoor_batch_rule_set_lookup, attributes below
Required:
    - name
    - profile_name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    profile_name        = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_batch_rule_set_lookup : (
        can(regex("^[a-zA-Z][\\da-zA-Z]{0,59}$", v.name))
      )
    ])
    error_message = "must be between 1 and 60 characters in length, begin with a letter and may contain only letters and numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_batch_rule_set_lookup : (
        can(regex("^[\\da-zA-Z][-\\da-zA-Z]{0,88}[\\da-zA-Z]$", v.profile_name))
      )
    ])
    error_message = "must be between 2 and 90 characters in length, begin with a letter or number, end with a letter or number and may contain only letters, numbers and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_batch_rule_set_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_batch_rule_set_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_batch_rule_set_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_batch_rule_set_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

