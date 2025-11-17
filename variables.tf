variable "tenancy_ocid" {
  description = "OCID of your tenancy"
  type        = string
}

variable "user_ocid" {
  description = "OCID of the user calling the API"
  type        = string
}

variable "fingerprint" {
  description = "Fingerprint of the API key"
  type        = string
}

variable "private_key_path" {
  description = "Path to the private key file"
  type        = string
}

variable "region" {
  description = "OCI region (e.g., us-ashburn-1, us-phoenix-1)"
  type        = string
  default     = "us-ashburn-1"
}

variable "compartment_ocid" {
  description = "OCID of the compartment where resources will be created"
  type        = string
}

variable "instance_name" {
  description = "Name for the compute instance"
  type        = string
  default     = "linux-instance"
}

variable "instance_shape" {
  description = "Shape of the instance (e.g., VM.Standard.E4.Flex)"
  type        = string
  default     = "VM.Standard.E4.Flex"
}

variable "ocpus" {
  description = "Number of OCPUs (equivalent to Mac Mini M2: 4 cores)"
  type        = number
  default     = 4
}

variable "memory_in_gbs" {
  description = "Memory in GB (equivalent to Mac Mini M2: 16GB)"
  type        = number
  default     = 16
}

variable "ssh_public_key" {
  description = "SSH public key for accessing the instance"
  type        = string
}

variable "vnc_password" {
  description = "Password for VNC remote desktop access (8 characters minimum)"
  type        = string
  sensitive   = true
}

