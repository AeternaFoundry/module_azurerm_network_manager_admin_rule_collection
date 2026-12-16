variable "network_manager_admin_rule_collections" {
  description = <<EOT
Map of network_manager_admin_rule_collections, attributes below
Required:
    - name
    - network_group_ids
    - security_admin_configuration_id
Optional:
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                            = string
    network_group_ids               = list(string)
    security_admin_configuration_id = string
    description                     = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rule_collections : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rule_collections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.security_admin_configuration_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rule_collections : (
        alltrue([for x in v.network_group_ids : can(regex("^(/[^/]+/[^/]+)+$", x))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

