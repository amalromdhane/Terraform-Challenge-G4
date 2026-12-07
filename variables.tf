variable "admin_ip" {
  description = "IP publique en CIDR pour l'acces SSH"
  type        = string
  default     = "0.0.0.0/0"
}
