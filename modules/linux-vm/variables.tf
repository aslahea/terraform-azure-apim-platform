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
