terraform {
  required_providers {
    yandex = { source = "yandex-cloud/yandex" }
  }
}

resource "yandex_vpc_network" "net" {
  name = "${var.env}-network"
}

resource "yandex_vpc_subnet" "subnet_front" {
  name           = "${var.env}-subnet-front"
  zone           = var.zone_front
  network_id     = yandex_vpc_network.net.id
  v4_cidr_blocks = [var.cidr_front]
}

resource "yandex_vpc_subnet" "subnet_back" {
  name           = "${var.env}-subnet-back"
  zone           = var.zone_back
  network_id     = yandex_vpc_network.net.id
  v4_cidr_blocks = [var.cidr_back]
}
