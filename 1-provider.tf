# export ARM_SUBSCRIPTION_ID="id"
#az aks get-credentials --resource-group aksdemo --name aksdemo-cluster --overwrite-existing
terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-rg-sg123"
    storage_account_name = "aksdemo1234"
    container_name       = "tfstatefile"
    key                  = "terraform.tfstate"
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.49.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "azurerm" {
  # Configuration options
  #subscription_id = "id"  
  features {

  }
}


resource "azurerm_resource_group" "aks_demo" {
  name     = "aksdemo"
  location = "Central US"

  tags = {
    environment = "dev"
  }
}
resource "random_string" "unique" {
  length  = 8
  special = false
  upper   = false
}