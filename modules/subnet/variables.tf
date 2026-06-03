variable "subnet_name" {
  description = "The name of the Subnet."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group in which to create the Subnet."
  type        = string
}

variable "vnet_name" {
  description = "The name of the Virtual Network."
  type        = string
}

variable "address_prefixes" {
  description = "The address prefixes for the Subnet."
  type        = list(string)
}

variable "private_endpoint_network_policies_enabled" {
  description = "Enable or disable network policies for private endpoints on the Subnet."
  type        = bool
  default     = true
}

variable "delegation" {
  description = "Optional configuration block for subnet delegation (e.g. for App Service VNet integration)."
  type = object({
    name = string
    service_delegation = object({
      name    = string
      actions = list(string)
    })
  })
  default = null
}
