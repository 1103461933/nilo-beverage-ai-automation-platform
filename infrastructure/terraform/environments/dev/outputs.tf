output "resource_group_name" {
  value = module.resource_group.name
}

output "vm_public_ip" {
  value = module.network.public_ip_address
}

output "vm_name" {
  value = module.linux_vm.name
}

output "storage_account_name" {
  value = module.storage.account_name
}

output "storage_container_name" {
  value = module.storage.container_name
}

output "key_vault_name" {
  value = module.key_vault.name
}

output "vm_managed_identity_principal_id" {
  value = module.linux_vm.managed_identity_principal_id
}


output "azure_openai_name" {
  value = var.enable_azure_openai ? module.azure_openai[0].name : null
}

output "azure_openai_endpoint" {
  value = var.enable_azure_openai ? module.azure_openai[0].endpoint : null
}

output "azure_openai_deployment_name" {
  value = var.enable_azure_openai ? module.azure_openai[0].deployment_name : null
}

output "azure_openai_resource_id" {
  value = var.enable_azure_openai ? module.azure_openai[0].id : null
}
