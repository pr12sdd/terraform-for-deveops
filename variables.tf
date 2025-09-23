variable "aws_instance_type" {
  default = "t2.micro"
  type    = string
}

variable "aws_amazon_machine_image" {
  default = "ami-0cfde0ea8edd312d4"
  type    = string
  description = "value"
}

variable "aws_default_volume_size" {
  default = 30
  type    = number
}

variable "env" {
  default = "prod"
  type=string
}
