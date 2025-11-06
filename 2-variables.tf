variable "rg_name" {
  default = "aksdemo"
}

variable "location" {
  default = "Central US"
}


variable "windows_admin_user" {
  type    = string
  default = "azureuser"
}

variable "windows_admin_password" {
  type    = string
  default = "Password@211ErenANDKaif"
}