variable "region" {
  description = "AWS Region"
  type = string
}

variable "vpc_cidr" {
  description = "CIDR for VPC"
  type = string
}

variable "public_subnet_1" {
  description = "Public Subet 1"
  type = string
}

variable "public_subnet_2" {
  description = "Public Subnet 2"
  type = string
}

variable "private_subnet_1" {
  description = "Private Subnet 1"
  type = string
}

variable "private_subnet_2" {
  description = "Private Subnet 2"
  type = string
}