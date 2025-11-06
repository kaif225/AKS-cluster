## Azure AKS Versions

output "versions" {
  value = data.azurerm_kubernetes_service_versions.current.versions
}

output "latest_version" {
  value = data.azurerm_kubernetes_service_versions.current.latest_version
}

output "aks_cluster_id" {
  value = azurerm_kubernetes_cluster.aksdemo.id
}

output "aks_cluster_name" {
  value = azurerm_kubernetes_cluster.aksdemo.name
}

output "aks_version" {
  value = azurerm_kubernetes_cluster.aksdemo.kubernetes_version
}

# Group ids 

output "group_id" {
  value = azuread_group.aks-admin.id
}

output "group_object_id" {
   value = azuread_group.aks-admin.object_id
}