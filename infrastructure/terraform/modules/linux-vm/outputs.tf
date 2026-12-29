output "name" {
  value = azurerm_linux_virtual_machine.this.name
}
output "id" {
  value = azurerm_linux_virtual_machine.this.id
}
output "managed_identity_principal_id" {
  value = azurerm_linux_virtual_machine.this.identity[0].principal_id
}
output "network_interface_id" {
  value = azurerm_network_interface.this.id
}
