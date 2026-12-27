variable "data_plane_resources" {
  description = <<EOT
Map of data_plane_resources, attributes below
Required:
    - parent_id
    - type
Optional:
    - body
    - create_headers
    - create_query_parameters
    - delete_headers
    - delete_query_parameters
    - ignore_casing
    - ignore_missing_property
    - locks
    - name
    - read_headers
    - read_query_parameters
    - replace_triggers_external_values
    - replace_triggers_refs
    - response_export_values
    - retry
    - sensitive_body
    - sensitive_body_version
    - update_headers
    - update_query_parameters
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    parent_id                        = string
    type                             = string
    body                             = optional(any)
    create_headers                   = optional(map(string))
    create_query_parameters          = optional(map(any))
    delete_headers                   = optional(map(string))
    delete_query_parameters          = optional(map(any))
    ignore_casing                    = optional(bool)
    ignore_missing_property          = optional(bool)
    locks                            = optional(list(string))
    name                             = optional(string)
    read_headers                     = optional(map(string))
    read_query_parameters            = optional(map(any))
    replace_triggers_external_values = optional(any)
    replace_triggers_refs            = optional(list(string))
    response_export_values           = optional(any)
    retry = optional(object({
      error_message_regex  = list(string)
      interval_seconds     = optional(number)
      max_interval_seconds = optional(number)
      multiplier           = optional(number)
      randomization_factor = optional(number)
    }))
    sensitive_body          = optional(any)
    sensitive_body_version  = optional(map(string))
    update_headers          = optional(map(string))
    update_query_parameters = optional(map(any))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_plane_resources : (
        v.retry == null || (length(distinct(v.retry.error_message_regex)) == length(v.retry.error_message_regex))
      )
    ])
    error_message = "must not contain duplicate values"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_plane_resources : (
        v.retry == null || (length(v.retry.error_message_regex) >= 1)
      )
    ])
    error_message = "must have at least 1 elements"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_plane_resources : (
        v.retry == null || (v.retry.interval_seconds == null || (v.retry.interval_seconds >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_plane_resources : (
        v.retry == null || (v.retry.interval_seconds == null || (v.retry.interval_seconds <= 120))
      )
    ])
    error_message = "must be at most 120"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_plane_resources : (
        v.retry == null || (v.retry.max_interval_seconds == null || (v.retry.max_interval_seconds >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_plane_resources : (
        v.retry == null || (v.retry.max_interval_seconds == null || (v.retry.max_interval_seconds <= 300))
      )
    ])
    error_message = "must be at most 300"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

