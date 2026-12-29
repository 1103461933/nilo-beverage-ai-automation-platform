module "resource_group" {
  source   = "../../modules/resource-group"
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "network" {
  source                  = "../../modules/network"
  name_prefix             = "nilo-${var.environment}"
  location                = module.resource_group.location
  resource_group_name     = module.resource_group.name
  allowed_admin_cidrs     = var.allowed_admin_cidrs
  vnet_address_space      = ["10.40.0.0/16"]
  subnet_address_prefixes = ["10.40.1.0/24"]
  tags                    = var.tags
}

module "linux_vm" {
  source                    = "../../modules/linux-vm"
  name                      = var.vm_name
  computer_name             = "nilo-dev"
  os_disk_name              = "osdisk-nilo-${var.environment}"
  location                  = module.resource_group.location
  resource_group_name       = module.resource_group.name
  size                      = var.vm_size
  admin_username            = var.admin_username
  ssh_public_key            = var.ssh_public_key
  subnet_id                 = module.network.subnet_id
  network_interface_name    = "nic-nilo-${var.environment}"
  public_ip_id              = module.network.public_ip_id
  network_security_group_id = module.network.network_security_group_id
  os_disk_size_gb           = 64
  os_disk_type              = "StandardSSD_LRS"
  tags                      = var.tags
}

module "storage" {
  source              = "../../modules/storage"
  name                = var.storage_account_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  container_name      = "nilo-documents"
  tags                = var.tags
}

module "key_vault" {
  source              = "../../modules/key-vault"
  name                = var.key_vault_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  tags                = var.tags
}

module "rbac" {
  source          = "../../modules/rbac"
  principal_id    = module.linux_vm.managed_identity_principal_id
  storage_scope   = module.storage.account_id
  key_vault_scope = module.key_vault.id
}

module "private_dns" {
  source = "../../modules/private-dns"

  resource_group_name = module.resource_group.name
  virtual_network_id  = module.network.vnet_id
  tags                = var.tags
}

module "storage_private_endpoint" {
  source = "../../modules/private-endpoint"

  name                = "pe-nilo-storage-dev"
  location            = var.location
  resource_group_name = module.resource_group.name
  subnet_id           = module.network.private_endpoint_subnet_id

  target_resource_id  = module.storage.account_id
  subresource_name    = "blob"
  private_dns_zone_id = module.private_dns.zone_ids["blob"]

  tags = var.tags
}

module "key_vault_private_endpoint" {
  source = "../../modules/private-endpoint"

  name                = "pe-nilo-keyvault-dev"
  location            = var.location
  resource_group_name = module.resource_group.name
  subnet_id           = module.network.private_endpoint_subnet_id

  target_resource_id  = module.key_vault.id
  subresource_name    = "vault"
  private_dns_zone_id = module.private_dns.zone_ids["keyvault"]

  tags = var.tags
}


module "azure_openai" {
  count  = var.enable_azure_openai ? 1 : 0
  source = "../../modules/azure-openai"

  name                = var.azure_openai_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  model_version       = var.azure_openai_model_version

  deployment_name = var.azure_openai_deployment_name
  model_name      = var.azure_openai_model_name
  capacity        = var.azure_openai_capacity

  principal_id = module.linux_vm.managed_identity_principal_id

  tags = var.tags
}

