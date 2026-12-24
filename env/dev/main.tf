terraform {
  required_providers {
    yandex = { source = "yandex-cloud/yandex" }
  }
}

provider "yandex" {
  service_account_key_file = "/home/user/yc-sa-key.json"
  cloud_id                 = "b1g2m5kglmietb1m5mpi"
  folder_id                = "b1gvjr3vntm1klv2gl55"
}

module "network" {
  source     = "../../modules/network"
  env        = "dev"
  zone_front = "ru-central1-a"
  zone_back  = "ru-central1-d"
  cidr_front = "10.10.3.0/24"
  cidr_back  = "10.10.2.0/24"
}

module "compute" {
  source          = "../../modules/compute"
  env             = "dev"
  zone_front      = "ru-central1-a"
  zone_back       = "ru-central1-d"
  subnet_front_id = module.network.subnet_front_id
  subnet_back_id  = module.network.subnet_back_id
}

output "dev_front_public_ip" { value = module.compute.front_public_ip }
output "dev_front_private_ip" { value = module.compute.front_private_ip }
