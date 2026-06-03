resource "azurerm_network_interface" "nic" {
  name                = var.nic_name
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.public_ip_address_id
  }

  tags = var.tags
}

# ==========================================
# Variables
# ==========================================
variable "nic_name" {
  description = "The name of the Network Interface."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where the Network Interface will be created."
  type        = string
}

variable "subnet_id" {
  description = "The ID of the Subnet to associate with the Network Interface."
  type        = string
}

variable "public_ip_address_id" {
  description = "Optional ID of a Public IP to associate with this Network Interface."
  type        = string
  default     = null
}

variable "tags" {
  description = "A mapping of tags to assign to the Network Interface."
  type        = map(string)
  default     = {}
}
