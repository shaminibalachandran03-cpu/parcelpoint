variable "resource_group_name" {
  description = "Existing resource group created by the trainer"
  type        = string
}

variable "location" {
  description = "Permitted Azure region"
  type        = string
}

variable "vm_size" {
  description = "Permitted VM size"
  type        = string
}

variable "team" {
  description = "Team ID, for example t01"
  type        = string
}

variable "environment" {
  type    = string
  default = "lab"
}

variable "vm_identity_id" {
  description = "Resource ID of the supplied VM managed identity"
  type        = string
  default     = ""
}

variable "ssh_public_key" {
  description = "Approved SSH public key (never the private key)"
  type        = string
}

variable "allowed_ssh_cidrs" {
  description = "IP ranges allowed to use SSH"
  type        = list(string)

  validation {
    condition     = length(var.allowed_ssh_cidrs) > 0 && !contains(var.allowed_ssh_cidrs, "0.0.0.0/0")
    error_message = "Give specific IP ranges; SSH must not be open to everyone."
  }
}
