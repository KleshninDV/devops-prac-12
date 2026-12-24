output "front_public_ip" {
  value = yandex_compute_instance.front.network_interface[0].nat_ip_address
}

output "front_private_ip" {
  value = yandex_compute_instance.front.network_interface[0].ip_address
}
