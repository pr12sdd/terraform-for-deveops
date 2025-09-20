output "ec2-public-ip" {
  value = aws_instance.ec2-instance.public_ip
}

output "ec2-public-dns"{
    value = aws_instance.ec2-instance.public_dns
}

output "ec2-private-ip" {
  value = aws_instance.ec2-instance.private_ip
}