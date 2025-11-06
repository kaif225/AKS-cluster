#Create Azure Entra ID Group for AKS admin access
resource "azuread_group" "aks-admin" {
  display_name = "${azurerm_resource_group.aks_demo.name}-cluster-administrator"
  description  = "Azure AKS admin user for ${azurerm_resource_group.aks_demo.name}-cluster"
  security_enabled = true 
}