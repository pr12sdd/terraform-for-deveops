# #keys(login)

# resource "aws_key_pair" "key-pair" {
#      key_name = "prakash_key"
#      public_key = file("prakash-key.pub")
# }

# #vpc

# resource "aws_default_vpc" "default" {

#     tags={
#         Name="Default VPC"
#     }
# }

# #security_group

# resource "aws_security_group" "prakash-security" {
#       name="prakash-sg"
#       description = "this will add a tf generated sg"
#       vpc_id = aws_default_vpc.default.id

#       ingress {
#         from_port = 22
#         to_port = 22
#         protocol = "tcp"
#         cidr_blocks = ["0.0.0.0/0"]
#         description = "22 port open for ssh"
#       }

#       ingress {
#         from_port = 80
#         to_port = 80
#         protocol = "tcp"
#         cidr_blocks = ["0.0.0.0/0"]
#         description = "80 port open for http request"
#       }

#       egress {
#         from_port = 0
#         to_port = 0
#         protocol = "-1"
#         cidr_blocks = ["0.0.0.0/0"]
#         description = "All ports open outbound rules"
#       }

#       tags={
#         Name="prakash-sg"
#       }
# }

# #aws-instance

# resource "aws_instance" "myinstance" {
#     key_name = aws_key_pair.key-pair.key_name
#     security_groups = [aws_security_group.prakash-security.name]
#     instance_type = "t2.micro"
#     ami = var.ec2_amazon_machine_image

#     root_block_device {
#       volume_size = var.ec2_volume_size
#       volume_type = var.ec2_volume_type
#     }

#     tags={
#         Name="prakash-instance"
#     }
  
# }