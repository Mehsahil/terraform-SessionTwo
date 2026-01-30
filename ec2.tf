#key_pair

resource "aws_key_pair" "ec2_key" {
    key_name = "terraform-ec2Pord-key"
    public_key = file("terraform-ec2-key.pub")  
}

#vpc

resource "aws_default_vpc" "default" {

    tags = {
      Name = "Default VPC"
    } 
}

#SG

resource "aws_security_group" "default_vpc_SG_Prod"{

   name = "ec2Prod_SG"
   description = "allow SSH, HTTP & HTTPS traffic"
   vpc_id = aws_default_vpc.default.id

#inbound_rules. ingress
ingress {
   from_port = 22
   to_port = 22
   protocol = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
   description = "allow ssh"
}

ingress {
   from_port = 80
   to_port = 80
   protocol = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
   description = "allow http"
}

ingress {
   from_port = 443
   to_port = 443
   protocol = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
   description = "allow https"
}

#outbund_rule.  egress
egress {
   from_port = 0
   to_port = 0
   protocol = "-1"
   cidr_blocks = ["0.0.0.0/0"]
   description = "allow all outbound traffic"
}

   tags = {
    Name = "ec2Prod_SG"
  }

}

#ec2_detail.

resource "aws_instance" "instance_one" {
       
    key_name = aws_key_pair.ec2_key.key_name
    security_groups = [ aws_security_group.default_vpc_SG_Prod.name]
    instance_type = var.ec2Prod_instance_type
    ami = var.ec2Prod_ami_id  # ubuntu
    user_data = file("install_nginx.sh")
    root_block_device {
       volume_size = var.ec2Prod_root_storage_size
       volume_type = "gp3"
    }
    
    tags ={
       Name = "ec2Prod_instance_terraform"
    }
    
}
