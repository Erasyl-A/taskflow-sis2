terraform {
  required_version = ">= 1.6.0"
  required_providers {
    hyperv = {
      source  = "registry.terraform.io/windsorcli/hyperv"
      version = "0.6.0"
    }
  }
}

provider "hyperv" {
  backend = "local"
}

variable "vm_name" {
  type    = string
  default = "TaskFlow-SIS6"
}

variable "vm_cpu" {
  type    = number
  default = 2
}

variable "vm_memory" {
  type    = number
  default = 4294967296
}

data "hyperv_virtual_switch" "network" {
  name = "Default Switch"
}

resource "hyperv_vhd" "disk" {
  path       = "C:/VMs/SIS6/${var.vm_name}.vhdx"
  vhd_type   = "dynamic"
  size_bytes = 32212254720
}

resource "hyperv_vm" "server" {
  name                 = var.vm_name
  generation           = 2
  path                 = "C:/VMs/SIS6/${var.vm_name}"
  cpu                  = { count = var.vm_cpu }
  memory               = { startup_bytes = var.vm_memory, dynamic = false }
  secure_boot          = true
  secure_boot_template = "MicrosoftUEFICertificateAuthority"
  network_adapter = [
    { name = "Network", switch_name = data.hyperv_virtual_switch.network.name }
  ]
  hard_disk_drive = [
    { path = hyperv_vhd.disk.path, controller_number = 0, controller_location = 0 }
  ]
  dvd_drive = [
    { iso_path = "C:/Users/Th/Downloads/ubuntu-26.04.1-live-server-amd64.iso", controller_number = 0, controller_location = 1 }
  ]
  boot_order = [
    { type = "dvd_drive", controller_number = 0, controller_location = 1 },
    { type = "hard_disk_drive", controller_number = 0, controller_location = 0 }
  ]
  state = { desired = "Running" }
}

output "vm_name" {
  value = hyperv_vm.server.name
}

output "vm_id" {
  value = hyperv_vm.server.vm_id
}


