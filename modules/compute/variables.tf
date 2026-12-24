variable "env" { type = string }
variable "zone_front" { type = string }
variable "zone_back" { type = string }
variable "subnet_front_id" { type = string }
variable "subnet_back_id" { type = string }
variable "ssh_key_path" {
  type    = string
  default = "/home/user/.ssh/id_ed25519.pub"
}
