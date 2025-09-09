variable "location" {
  description = "The Azure region where resources will be created."
  type        = string
  default     = "East US"
}

variable "vm_size" {
  description = "The size of the virtual machine."
  type        = string
  default     = "Standard_DS1_v2"
}

variable "admin_username" {
  description = "The admin username for the virtual machine."
  type        = string
  default     = "adminuser"
}

variable "admin_password" {
  description = "The admin password for the virtual machine."
  type        = string
  sensitive   = true
}

variable "vnet_name" {
  description = "The name of the virtual network."
  type        = string
  default     = "myVNet"
}

variable "subnet_name" {
  description = "The name of the subnet."
  type        = string
  default     = "mySubnet"
}

variable "nsg_name" {
  description = "The name of the network security group."
  type        = string
  default     = "myNSG"
}

variable "public_ip_name" {
  description = "The name of the public IP address."
  type        = string
  default     = "myPublicIP"
}