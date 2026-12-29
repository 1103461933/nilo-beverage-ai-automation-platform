
variable "name" {
  description = "Globally unique Azure OpenAI account name."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "resource_group_name" {
  type = string
}

variable "deployment_name" {
  description = "Azure OpenAI model deployment name."
  type        = string
  default     = "nilo-gpt4o-mini"
}

variable "model_name" {
  description = "OpenAI model name."
  type        = string
  default     = "gpt-4o-mini"
}

variable "capacity" {
  description = "Deployment capacity in thousands of tokens per minute."
  type        = number
  default     = 1

  validation {
    condition     = var.capacity >= 1
    error_message = "Capacity must be at least 1."
  }
}

variable "principal_id" {
  description = "System Assigned Managed Identity principal ID."
  type        = string
}

variable "tags" {
  type = map(string)
}

variable "model_version" {
  description = "Azure OpenAI model version."
  type        = string
  default     = "2026-03-17"
}