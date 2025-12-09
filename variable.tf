variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "canadacentral"
}

variable "rg_name" {
  description = "Resource group name"
  type        = string
  default     = "rg-banking-prod"
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
  default     = "vnet-banking-prod"
}

variable "vnet_address_space" {
  description = "Address space for the VNet"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_frontend_cidr" {
  type    = list(string)
  default = ["10.0.1.0/24"]
}

variable "subnet_app_cidr" {
  type    = list(string)
  default = ["10.0.2.0/24"]
}

variable "subnet_data_cidr" {
  type    = list(string)
  default = ["10.0.3.0/24"]
}
variable "subnet_firewall_cidr" {
  type    = list(string)
  default = ["10.0.0.0/26"]
}

variable "subnet_bastion_cidr" {
  type    = list(string)
  default = ["10.0.0.64/26"]
}


variable "admin_username" {
  type    = string
  default = "azureadmin"
}

variable "admin_password" {
  type      = string
  sensitive = true
}
