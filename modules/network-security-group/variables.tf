variable "nsg_name" {
  description = "The name of the Network Security Group."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group in which to create the Network Security Group."
  type        = string
}

variable "location" {
  description = "The Azure region where the Network Security Group will be created."
  type        = string
}

variable "rules" {
  description = "List of security rules to configure in the Network Security Group."
  type = list(object({
    name                         = string
    priority                     = number
    direction                    = string
    access                       = string
    protocol                     = string
    source_port_range            = optional(string)
    source_port_ranges           = optional(list(string))
    destination_port_range       = optional(string)
    destination_port_ranges      = optional(list(string))
    source_address_prefix        = optional(string)
    source_address_prefixes      = optional(list(string))
    destination_address_prefix   = optional(string)
    destination_address_prefixes = optional(list(string))
  }))
  default = []
}

variable "tags" {
  description = "A mapping of tags to assign to the Network Security Group."
  type        = map(string)
  default     = {}
}
