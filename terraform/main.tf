# 1. Cấu hình nhà cung cấp (Azure)
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# 2. Tạo Resource Group
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

# 3. Tạo Azure Container Registry (ACR) để lưu Docker Image
resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku                 = "Basic" # Gói Basic tiết kiệm chi phí cho đồ án
  admin_enabled       = true    # Bật admin để dễ đăng nhập đẩy image
}

# 4. Tạo Log Analytics Workspace (Bắt buộc cho Container Apps)
resource "azurerm_log_analytics_workspace" "law" {
  name                = "law-${var.aca_env_name}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

# 5. Tạo Azure Container Apps Environment (Môi trường mạng nội bộ cho Microservices)
resource "azurerm_container_app_environment" "aca_env" {
  name                       = var.aca_env_name
  location                   = azurerm_resource_group.rg.location
  resource_group_name        = azurerm_resource_group.rg.name
  log_analytics_workspace_id = azurerm_log_analytics_workspace.law.id
}