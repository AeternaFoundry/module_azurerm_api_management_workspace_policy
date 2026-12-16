output "api_management_workspace_policies_id" {
  description = "Map of id values across all api_management_workspace_policies, keyed the same as var.api_management_workspace_policies except keys with no id are omitted"
  value       = { for k, v in azurerm_api_management_workspace_policy.api_management_workspace_policies : k => v.id if v.id != null && length(v.id) > 0 }
}
output "api_management_workspace_policies_api_management_workspace_id" {
  description = "Map of api_management_workspace_id values across all api_management_workspace_policies, keyed the same as var.api_management_workspace_policies except keys with no api_management_workspace_id are omitted"
  value       = { for k, v in azurerm_api_management_workspace_policy.api_management_workspace_policies : k => v.api_management_workspace_id if v.api_management_workspace_id != null && length(v.api_management_workspace_id) > 0 }
}
output "api_management_workspace_policies_xml_content" {
  description = "Map of xml_content values across all api_management_workspace_policies, keyed the same as var.api_management_workspace_policies except keys with no xml_content are omitted"
  value       = { for k, v in azurerm_api_management_workspace_policy.api_management_workspace_policies : k => v.xml_content if v.xml_content != null && length(v.xml_content) > 0 }
}
output "api_management_workspace_policies_xml_link" {
  description = "Map of xml_link values across all api_management_workspace_policies, keyed the same as var.api_management_workspace_policies except keys with no xml_link are omitted"
  value       = { for k, v in azurerm_api_management_workspace_policy.api_management_workspace_policies : k => v.xml_link if v.xml_link != null && length(v.xml_link) > 0 }
}

