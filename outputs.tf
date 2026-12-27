output "data_plane_resources_id" {
  description = "Map of id values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.id }
}
output "data_plane_resources_body" {
  description = "Map of body values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.body }
}
output "data_plane_resources_create_headers" {
  description = "Map of create_headers values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.create_headers }
}
output "data_plane_resources_create_query_parameters" {
  description = "Map of create_query_parameters values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.create_query_parameters }
}
output "data_plane_resources_delete_headers" {
  description = "Map of delete_headers values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.delete_headers }
}
output "data_plane_resources_delete_query_parameters" {
  description = "Map of delete_query_parameters values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.delete_query_parameters }
}
output "data_plane_resources_ignore_casing" {
  description = "Map of ignore_casing values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.ignore_casing }
}
output "data_plane_resources_ignore_missing_property" {
  description = "Map of ignore_missing_property values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.ignore_missing_property }
}
output "data_plane_resources_locks" {
  description = "Map of locks values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.locks }
}
output "data_plane_resources_name" {
  description = "Map of name values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.name }
}
output "data_plane_resources_output" {
  description = "Map of output values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.output }
}
output "data_plane_resources_parent_id" {
  description = "Map of parent_id values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.parent_id }
}
output "data_plane_resources_read_headers" {
  description = "Map of read_headers values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.read_headers }
}
output "data_plane_resources_read_query_parameters" {
  description = "Map of read_query_parameters values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.read_query_parameters }
}
output "data_plane_resources_replace_triggers_external_values" {
  description = "Map of replace_triggers_external_values values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.replace_triggers_external_values }
}
output "data_plane_resources_replace_triggers_refs" {
  description = "Map of replace_triggers_refs values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.replace_triggers_refs }
}
output "data_plane_resources_response_export_values" {
  description = "Map of response_export_values values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.response_export_values }
}
output "data_plane_resources_retry" {
  description = "Map of retry values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.retry }
}
output "data_plane_resources_sensitive_body_version" {
  description = "Map of sensitive_body_version values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.sensitive_body_version }
}
output "data_plane_resources_type" {
  description = "Map of type values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.type }
}
output "data_plane_resources_update_headers" {
  description = "Map of update_headers values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.update_headers }
}
output "data_plane_resources_update_query_parameters" {
  description = "Map of update_query_parameters values across all data_plane_resources, keyed the same as var.data_plane_resources"
  value       = { for k, v in azapi_data_plane_resource.data_plane_resources : k => v.update_query_parameters }
}

