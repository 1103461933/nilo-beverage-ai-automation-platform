variable "name_prefix" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "allowed_admin_cidrs" {
  type = list(string)
  validation {
    condition     = length(var.allowed_admin_cidrs) > 0 && alltrue([for cidr in var.allowed_admin_cidrs : can(cidrhost(cidr, 0))])
    error_message = "allowed_admin_cidrs must contain at least one valid CIDR."
  }
}
variable "vnet_address_space" { type = list(string) }
variable "subnet_address_prefixes" { type = list(string) }
variable "tags" {
  type    = map(string)
  default = {}
}
