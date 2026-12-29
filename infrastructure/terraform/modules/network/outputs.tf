output "subnet_id" {
  value = azurerm_subnet.this.id
}
output "public_ip_id" {
  value = azurerm_public_ip.this.id
}
output "public_ip_address" {
  value = azurerm_public_ip.this.ip_address
}
output "network_security_group_id" {
  value = azurerm_network_security_group.this.id
}
output "private_endpoint_subnet_id" {
  value = azurerm_subnet.private_endpoints.id
}

output "vnet_id" {
  value = azurerm_virtual_network.this.id
}