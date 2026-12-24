terraform {
  required_providers {
    yandex = { source = "yandex-cloud/yandex" }
  }
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2404-lts-oslogin"
}

resource "yandex_compute_disk" "front_disk" {
  name     = "${var.env}-front-disk"
  type     = "network-hdd"
  zone     = var.zone_front
  size     = 10
  image_id = data.yandex_compute_image.ubuntu.id
}

resource "yandex_compute_instance" "front" {
  name        = "${var.env}-front"
  platform_id = "standard-v3"
  zone        = var.zone_front

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk { disk_id = yandex_compute_disk.front_disk.id }

  network_interface {
    subnet_id = var.subnet_front_id
    nat       = true
  }

  metadata = {
    ssh-keys  = "ubuntu:${file(var.ssh_key_path)}"
    user-data = <<-EOT
      #cloud-config
      package_update: true
      packages:
        - nginx
      runcmd:
        - echo "Hello from ${var.env}-front!" > /var/www/html/index.html
        - systemctl restart nginx
    EOT
  }
}
