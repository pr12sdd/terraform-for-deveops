# output "ec2-public-ip" {
#   value = {
#     for key,value in aws_instance.ec2-instance:key=>value.public_ip
#   }
# }

output "aws-public-ip" {
     value=[
      for key in aws_instance.ec2-instance:key.public_ip
     ]
}

output "ec2-public-dns" {
  value = {
    for key,value in aws_instance.ec2-instance:key=>value.public_dns
  }
}

output "ec2-private-ip" {
  value = {
    for key,value in aws_instance.ec2-instance:key=>value.private_ip
  }
}

