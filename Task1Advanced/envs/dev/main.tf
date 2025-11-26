terraform {
  required_version = ">= 1.5.0"

  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = ">= 0.95"
    }
  }
}

provider "yandex" {
  zone = "ru-central1-a"
}

module "vm" {
  source    = "../../modules/vm"
  cpu       = var.cpu
  memory    = var.memory
  disk_size = var.disk_size
  subnet_id = var.subnet_id
  ssh_key   = var.ssh_key
}

variable "cpu" {}
variable "memory" {}
variable "disk_size" {}
variable "subnet_id" {}
variable "ssh_key" {}
