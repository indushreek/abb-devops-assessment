variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "Resource Group name."
  type        = string
  default     = "rg-devops-assessment"
}

variable "acr_name" {
  description = "ACR name (must be globally unique, 5-50 lowercase alphanumeric)."
  type        = string
  default     = "youracrunique12345"
}

variable "acr_sku" {
  description = "ACR SKU: Basic, Standard, Premium."
  type        = string
  default     = "Basic"
}

variable "aks_name" {
  description = "AKS cluster name."
  type        = string
  default     = "aks-devops-assessment"
}

variable "dns_prefix" {
  description = "DNS prefix for AKS."
  type        = string
  default     = "aks-devops"
}

variable "kubernetes_version" {
  description = "AKS Kubernetes version (leave empty to use Azure default)."
  type        = string
  default     = ""
}

variable "node_count" {
  description = "Number of nodes in the default node pool."
  type        = number
  default     = 2
}

variable "node_vm_size" {
  description = "VM size for AKS nodes."
  type        = string
  default     = "Standard_B2s"
}

variable "os_disk_size_gb" {
  description = "OS disk size for nodes."
  type        = number
  default     = 30
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default = {
    project = "devops-assessment"
    owner   = "candidate"
  }
}
