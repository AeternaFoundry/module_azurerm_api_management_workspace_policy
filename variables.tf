variable "api_management_workspace_policies" {
  description = <<EOT
Map of api_management_workspace_policies, attributes below
Required:
    - api_management_workspace_id
Optional:
    - xml_content
    - xml_link
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_management_workspace_id = string
    xml_content                 = optional(string)
    xml_link                    = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

