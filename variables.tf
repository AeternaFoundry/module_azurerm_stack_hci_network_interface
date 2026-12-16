variable "stack_hci_network_interfaces" {
  description = <<EOT
Map of stack_hci_network_interfaces, attributes below
Required:
    - custom_location_id
    - location
    - name
    - resource_group_name
    - ip_configuration (block):
        - private_ip_address (optional)
        - subnet_id (required)
Optional:
    - dns_servers
    - mac_address
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    custom_location_id  = string
    location            = string
    name                = string
    resource_group_name = string
    dns_servers         = optional(list(string))
    mac_address         = optional(string)
    tags                = optional(map(string))
    ip_configuration = object({
      private_ip_address = optional(string)
      subnet_id          = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_network_interfaces : (
        can(regex("^[a-zA-Z0-9][\\-\\.\\_a-zA-Z0-9]{0,78}[a-zA-Z0-9]$", v.name))
      )
    ])
    error_message = "name must begin and end with an alphanumeric character, be between 2 and 80 characters in length and can only contain alphanumeric characters, hyphens, periods or underscores."
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_network_interfaces : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_network_interfaces : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_network_interfaces : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_network_interfaces : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_network_interfaces : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_network_interfaces : (
        v.mac_address == null || (length(v.mac_address) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stack_hci_network_interfaces : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 9 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

