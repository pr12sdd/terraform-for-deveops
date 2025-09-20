variable "aws_instance_type" {
    default = "t2.micro"
    type = string
}

variable "aws_amazon_machine_image"{
    default = "ami-0cfde0ea8edd312d4"
    type=string
}

variable "aws_volume_size" {
     default = 15
     type = number
}
