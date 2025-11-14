output "instance_id" {
  description = "OCID of the created instance"
  value       = oci_core_instance.instance.id
}

output "instance_public_ip" {
  description = "Public IP address of the instance"
  value       = data.oci_core_vnic.instance_vnic.public_ip_address
}

output "instance_private_ip" {
  description = "Private IP address of the instance"
  value       = data.oci_core_vnic.instance_vnic.private_ip_address
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i ~/.ssh/id_rsa ubuntu@${data.oci_core_vnic.instance_vnic.public_ip_address}"
}

output "vcn_id" {
  description = "OCID of the VCN"
  value       = oci_core_vcn.vcn.id
}

