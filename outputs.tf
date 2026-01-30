output "ec2_public_ip" {
   value = aws_instance.instance_one.public_ip
}


output "ec2_public_dns" {
   value = aws_instance.instance_one.public_dns
}

output "ec2_private_ip" {
   value = aws_instance.instance_one.private_ip
}
