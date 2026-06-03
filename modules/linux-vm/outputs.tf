output "id" {
  description = "The ID of the Linux Virtual Machine."
  value       = azurerm_linux_virtual_machine.vm.id
}

output "private_key_pem" {
  description = "The dynamically generated SSH private key PEM file."
  value       = tls_private_key.ssh_key.private_key_pem
  sensitive   = true
}

output "public_key_openssh" {
  description = "The dynamically generated SSH public key."
  value       = tls_private_key.ssh_key.public_key_openssh
}
