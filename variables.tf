variable "eventgrid_namespace_topics" {
  description = <<EOT
Map of eventgrid_namespace_topics, attributes below
Required:
    - eventgrid_namespace_id
    - name
Optional:
    - event_retention_in_days
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    eventgrid_namespace_id  = string
    name                    = string
    event_retention_in_days = optional(number)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.eventgrid_namespace_topics : (
        (length(v.name) > 0) && (can(regex("^[a-zA-Z0-9-]{3,50}$", v.name)))
      )
    ])
    error_message = "all of: must not be empty; Event Grid Namespace Topic name must be 3 - 50 characters long, contain only letters, numbers and hyphens."
  }
  validation {
    condition = alltrue([
      for k, v in var.eventgrid_namespace_topics : (
        can(regex("^(/[^/]+/[^/]+)+$", v.eventgrid_namespace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.eventgrid_namespace_topics : (
        v.event_retention_in_days == null || (v.event_retention_in_days >= 1 && v.event_retention_in_days <= 7)
      )
    ])
    error_message = "must be between 1 and 7"
  }
}

