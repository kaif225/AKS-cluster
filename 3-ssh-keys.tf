resource "tls_private_key" "ssh_keys" {
  algorithm = "RSA"
  rsa_bits  = "4096"
}

resource "local_file" "pem_key" {
  filename        = "aks.pem"
  content         = tls_private_key.ssh_keys.private_key_pem
  file_permission = "0400"
}

