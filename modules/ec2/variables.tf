variable "ami" {
  type = string
}

variable "instance_type" {
  type = string
  default = "t2.micro"
}

variable "key_name" {
  type = string
}

variable "sg_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "tags" {
  type = string
}