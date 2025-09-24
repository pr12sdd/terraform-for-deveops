# Keys (login)
resource "aws_key_pair" "key-pair" {
  key_name   = "terrafoorm-aws-key"
  public_key = file("terraform-aws-key.pub")
}

# vpc (security groups)

resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}

#security group

resource "aws_security_group" "mysecuritygroup" {
  name        = "ec2-sg-updated"
  description = "This is my security group which acts as a firewall for my ec2 instance"
  vpc_id      = aws_default_vpc.default.id


  #ingress

  ingress {
    from_port   = 22
    to_port     = 22
    description = "SSH port open"
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    description = "For Http port open"
    cidr_blocks = ["0.0.0.0/0"]
    protocol    = "tcp"
  }





  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "All access open engress"
  }

  tags = {
    Name = "ec2-sg-updated"
  }

}

# ec2 instance

resource "aws_instance" "ec2-instance" {
  key_name        = aws_key_pair.key-pair.key_name
  security_groups = [aws_security_group.mysecuritygroup.name]
  #instance_type   = var.aws_instance_type
  instance_type = each.value
  ami             = var.aws_amazon_machine_image
  user_data       = file("nginx-install.sh")
  # count = 3 #meta arguments
  for_each=tomap(
    {
      prakash-instance-123="t2.micro"
      prakash-instance-21="t2.medium"
      prakash-instance-new="t2.micro"
    }
  )

  depends_on = [ aws_security_group.mysecuritygroup,aws_key_pair.key-pair ]

  root_block_device {
    volume_size = var.env=="prod"?var.aws_default_volume_size:20
    volume_type = "gp3"
  }

  tags = {
    Name = each.key
  }
}


# resource "aws_instance" "prakash-instance-1" {
#   ami="unknown"
#   instance_type="unknown"
# }

# resource "aws_instance" "prakash-instance-2" {
#   ami="unknown"
#   instance_type="unknown"
# }
