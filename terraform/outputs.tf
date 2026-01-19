output "resource_group_name" {
  value       = azurerm_resource_group.rg.name
  description = "Created Resource Group name."
}

output "acr_name" {
  value       = azurerm_container_registry.acr.name
  description = "Created ACR name."
}

output "acr_login_server" {
  value       = azurerm_container_registry.acr.login_server
  description = "ACR login server (e.g., <acr>.azurecr.io)."
}

output "aks_name" {
  value       = azurerm_kubernetes_cluster.aks.name
  description = "Created AKS cluster name."
}

output "aks_kube_config" {
  value       = azurerm_kubernetes_cluster.aks.kube_config_raw
  sensitive   = true
  description = "Raw kubeconfig for the AKS cluster (sensitive)."
}
