output "ssh_instructions" {
  value = "ssh ${local.vm_username}@${azurerm_public_ip.pip.ip_address}"
}

output "scp_instructions" {
  value = "scp ../On-Vm/main.tf ${local.vm_username}@${azurerm_public_ip.pip.ip_address}:"
}
