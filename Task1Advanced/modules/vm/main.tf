resource "yandex_compute_instance" "vm" {
  name        = "vm-test"
  platform_id = "standard-v3"

  resources {
    cores  = var.cpu
    memory = var.memory
  }

  boot_disk {
    initialize_params {
      size = var.disk_size
      type = "network-ssd"
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = true
  }

  metadata = {
    ssh-keys = var.ssh_key
  }
}
