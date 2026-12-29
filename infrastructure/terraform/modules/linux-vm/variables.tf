variable "name" {
  type = string
}
variable "computer_name" {
  type = string
}
variable "os_disk_name" {
  type = string
}
variable "location" {
  type = string
}
variable "resource_group_name" {
  type = string
}
variable "size" {
  type = string
}
variable "admin_username" {
  type = string
}
variable "ssh_public_key" {
  type      = string
  sensitive = true
}
variable "subnet_id" {
  type = string
}
variable "public_ip_id" {
  type = string
}
variable "network_security_group_id" {
  type = string
}
variable "network_interface_name" {
  type = string
}
variable "os_disk_size_gb" {
  type    = number
  default = 64
}
variable "os_disk_type" {
  type    = string
  default = "StandardSSD_LRS"
}
variable "tags" {
  type    = map(string)
  default = {}
}
