
resource "azurerm_cognitive_account" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  kind                = "OpenAI"
  sku_name            = "S0"

  custom_subdomain_name = var.name

  # Authenticate through Microsoft Entra ID.
  local_auth_enabled = false

  # Public endpoint protected by Entra ID and RBAC.
  public_network_access_enabled = true

  tags = var.tags
}

resource "azurerm_cognitive_deployment" "this" {
  name                 = var.deployment_name
  cognitive_account_id = azurerm_cognitive_account.this.id

  model {
    format  = "OpenAI"
    name    = var.model_name
    version = var.model_version

    # Omit version to use the provider/API default.
  }

  sku {
    name     = "GlobalStandard"
    capacity = var.capacity
  }

  version_upgrade_option = "OnceNewDefaultVersionAvailable"
}

resource "azurerm_role_assignment" "vm_openai_user" {
  scope                = azurerm_cognitive_account.this.id
  role_definition_name = "Cognitive Services OpenAI User"
  principal_id         = var.principal_id
  principal_type       = "ServicePrincipal"
}
