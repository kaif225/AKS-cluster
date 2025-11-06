# Create Log Analytic Workspace

resource "azurerm_log_analytics_workspace" "insights" {
  name                = "log-${random_string.unique.id}"
  location            = azurerm_resource_group.aks_demo.location
  resource_group_name = azurerm_resource_group.aks_demo.name
  retention_in_days   = 30
}

