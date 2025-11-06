resource "azurerm_kubernetes_cluster" "aksdemo" {
  name                = "${azurerm_resource_group.aks_demo.name}-cluster"
  location            = azurerm_resource_group.aks_demo.location
  resource_group_name = azurerm_resource_group.aks_demo.name
  dns_prefix          = "${azurerm_resource_group.aks_demo.name}-cluster"
  kubernetes_version  = data.azurerm_kubernetes_service_versions.current.latest_version
  node_resource_group = "${azurerm_resource_group.aks_demo.name}-nrg"

  default_node_pool {
    name = "default"
    # node_count = 1 not needed as we are enabling autoscaling
    vm_size              = "Standard_D2_v2"
    orchestrator_version = data.azurerm_kubernetes_service_versions.current.latest_version
    zones                = [1, 2, 3]
    auto_scaling_enabled = true
    max_count            = 3
    min_count            = 1
    os_disk_size_gb      = 30
    type                 = "VirtualMachineScaleSets"
    node_labels = {
      nodepool-type = "system"
      environment   = "dev"
      nodepoolos    = "linux"
    }
    tags = {
      nodepool-type = "system"
      environment   = "dev"
      nodepoolos    = "linux"
    }
  }

  identity {
    type = "SystemAssigned"
  }

  # Add on Profiles

  oms_agent {
    log_analytics_workspace_id = azurerm_log_analytics_workspace.insights.id

  }
  azure_policy_enabled = true 


  #RBAC and Azure AD integration 

  azure_active_directory_role_based_access_control {
    admin_group_object_ids = [azuread_group.aks-admin.object_id]
    azure_rbac_enabled     = true
  }

  #Windows Profile
  windows_profile {
    admin_username = var.windows_admin_user
    admin_password = var.windows_admin_password
  }
  #Limux Profile

  linux_profile {
    admin_username = "ubuntu"
    ssh_key {
      key_data = tls_private_key.ssh_keys.public_key_openssh
    }
  }

  #
  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
  }

  tags = {
    Environment = "dev"
  }
}

# output "client_certificate" {
#   value     = azurerm_kubernetes_cluster.example.kube_config[0].client_certificate
#   sensitive = true
# }

# output "kube_config" {
#   value = azurerm_kubernetes_cluster.example.kube_config_raw

#   sensitive = true
# }
