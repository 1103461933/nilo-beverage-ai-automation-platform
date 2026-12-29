variable "subscription_id" {
  description = "Azure subscription ID."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "Dedicated resource group for this lab."
  type        = string
  default     = "rg-nilo-automation-dev"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "vm_name" {
  type    = string
  default = "vm-nilo-automation-dev"
}

variable "vm_size" {
  description = "Validate availability and current pricing in the selected region before apply."
  type        = string
  default     = "Standard_B2ms"
}

variable "admin_username" {
  type    = string
  default = "azureadmin"
}

variable "ssh_public_key" {
  description = "Contents of the SSH public key (never provide a private key)."
  type        = string
  sensitive   = true
}

variable "allowed_admin_cidrs" {
  description = "Public IPv4 CIDRs allowed for SSH and initial HTTPS access."
  type        = list(string)
  validation {
    condition     = length(var.allowed_admin_cidrs) > 0 && alltrue([for cidr in var.allowed_admin_cidrs : can(cidrhost(cidr, 0))])
    error_message = "allowed_admin_cidrs must contain at least one valid CIDR."
  }
}

variable "storage_account_name" {
  description = "Globally unique, 3-24 lowercase alphanumeric characters."
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.storage_account_name))
    error_message = "Storage account name must be 3-24 lowercase letters or numbers."
  }
}

variable "key_vault_name" {
  description = "Globally unique Key Vault name."
  type        = string
  validation {
    condition     = length(var.key_vault_name) >= 3 && length(var.key_vault_name) <= 24
    error_message = "Key Vault name must be between 3 and 24 characters."
  }
}

variable "tags" {
  type = map(string)
  default = {
    project     = "nilo-beverage-ai-automation"
    environment = "dev"
    managed_by  = "terraform"
  }
}



variable "enable_azure_openai" {
  description = "Enable Azure OpenAI resources for the NILO POC."
  type        = bool
  default     = true
}

variable "azure_openai_name" {
  description = "Globally unique Azure OpenAI account name."
  type        = string
  default     = "nilo-openai-dev-911"
}

variable "azure_openai_deployment_name" {
  description = "Azure OpenAI model deployment name."
  type        = string
  default     = "nilo-gpt54-mini"
}

variable "azure_openai_model_name" {
  description = "Azure OpenAI model."
  type        = string
  default     = "gpt-5.4-mini"
}

variable "azure_openai_capacity" {
  description = "Deployment capacity in thousands of tokens per minute."
  type        = number
  default     = 1
}

variable "azure_openai_model_version" {
  description = "Azure OpenAI model version for the NILO POC."
  type        = string
  default     = "2026-03-17"
}
