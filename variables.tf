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
}

