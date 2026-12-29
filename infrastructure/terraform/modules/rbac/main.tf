resource "azurerm_role_assignment" "storage_blob_contributor" {
  scope                = var.storage_scope
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = var.principal_id
}

resource "azurerm_role_assignment" "key_vault_secrets_user" {
  scope                = var.key_vault_scope
  role_definition_name = "Key Vault Secrets User"
  principal_id         = var.principal_id
}
