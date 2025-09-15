variable "project_name" {
  type = string
}

variable "vpc_cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}

variable "private_subnet" {
  type    = string
}

variable "public_subnet" {
  type    = string
}

variable "db_subnet" {
  type    = string
}

variable "availability_zone" {
  type    = string
}
