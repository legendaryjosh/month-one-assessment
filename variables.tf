variable "region" {
    description = "The AWS region to deploy resources to"
    type = string
    default = "eu-west-2"
}
variable "my_ip" {
  description = "Your IP address for SSH access"
  type        = string
}
variable "key_name" {
  description = "SSH key pair name"
  type        = string
}

variable "instance_type_micro" {
  type    = string
  default = "t3.micro"
}

variable "instance_type_small" {
  type    = string
  default = "t3.small"
}
variable "instance_password" {
  description = "Password for EC2 instances"
  type        = string
  sensitive   = true
}