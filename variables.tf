variable "automation_connection_types" {
  description = <<EOT
Map of automation_connection_types, attributes below
Required:
    - automation_account_name
    - name
    - resource_group_name
    - field (block):
        - is_encrypted (optional)
        - is_optional (optional)
        - name (required)
        - type (required)
Optional:
    - is_global
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    automation_account_name = string
    name                    = string
    resource_group_name     = string
    is_global               = optional(bool)
    field = list(object({
      is_encrypted = optional(bool)
      is_optional  = optional(bool)
      name         = string
      type         = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_types : (
        length(v.field) >= 1
      )
    ])
    error_message = "Each field list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_types : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_types : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_types : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_types : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_types : (
        can(regex("^[0-9a-zA-Z][-0-9a-zA-Z]{4,48}[0-9a-zA-Z]$", v.automation_account_name))
      )
    ])
    error_message = "The account name must start with a letter or number.  The account name can contain letters, numbers, and dashes. The final character must be a letter or a number. The account name length must be from 6 to 50 characters."
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_types : (
        can(regex("^[\\w\\-]{1,128}$", v.name))
      )
    ])
    error_message = "contain only letters, numbers hyphens and underscore. The value must be between 1 and 128 characters long"
  }
}

