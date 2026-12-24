variable "region" {
  type    = string
  default = "ap-south-1"
}
variable "team" {
  type        = string
  description = "short lowercase name, e.g. team1"
}
variable "instance_type" {
  type    = string
  default = "t3.small"
}
variable "admin_cidr" {
  type        = string
  description = "Your public IP/32"
  validation {
    condition     = var.admin_cidr != "0.0.0.0/0"
    error_message = "Do not open the VM to the internet."
  }
}
variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/greengrid.pub"
}
