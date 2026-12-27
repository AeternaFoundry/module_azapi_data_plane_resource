resource "azapi_data_plane_resource" "data_plane_resources" {
  for_each = var.data_plane_resources

  parent_id                        = each.value.parent_id
  type                             = each.value.type
  body                             = each.value.body
  create_headers                   = each.value.create_headers
  create_query_parameters          = each.value.create_query_parameters
  delete_headers                   = each.value.delete_headers
  delete_query_parameters          = each.value.delete_query_parameters
  ignore_casing                    = each.value.ignore_casing
  ignore_missing_property          = each.value.ignore_missing_property
  locks                            = each.value.locks
  name                             = each.value.name
  read_headers                     = each.value.read_headers
  read_query_parameters            = each.value.read_query_parameters
  replace_triggers_external_values = each.value.replace_triggers_external_values
  replace_triggers_refs            = each.value.replace_triggers_refs
  response_export_values           = each.value.response_export_values
  retry                            = each.value.retry
  sensitive_body                   = each.value.sensitive_body
  sensitive_body_version           = each.value.sensitive_body_version
  update_headers                   = each.value.update_headers
  update_query_parameters          = each.value.update_query_parameters

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

