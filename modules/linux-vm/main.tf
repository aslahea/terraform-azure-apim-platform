# Generates an SSH key pair dynamically to guarantee friction-free deployment
resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                  = var.vm_name
  resource_group_name   = var.resource_group_name
  location              = var.location
  size                  = var.size
  admin_username        = var.admin_username
  network_interface_ids = var.nic_ids

  admin_ssh_key {
    username   = var.admin_username
    public_key = tls_private_key.ssh_key.public_key_openssh
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  custom_data = var.custom_data

  tags = var.tags
}

# ==========================================
# Variables
# ==========================================
variable "vm_name" {
  description = "The name of the Linux Virtual Machine."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where the Virtual Machine will be created."
  type        = string
}

variable "size" {
  description = "The size of the Virtual Machine."
  type        = string
  default     = "Standard_B1ms" # Cost-effective default for Dev/Test
}

variable "admin_username" {
  description = "The admin username for SSH access."
  type        = string
  default     = "azureuser"
}

variable "nic_ids" {
  description = "A list of Network Interface IDs to attach to the VM."
  type        = list(string)
}

variable "custom_data" {
  description = "Base64 encoded cloud-init template for VM bootstrapping."
  type        = string
  default     = null
}

variable "tags" {
  description = "A mapping of tags to assign to the VM resources."
  type        = map(string)
  default     = {}
}
