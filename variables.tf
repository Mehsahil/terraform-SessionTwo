variable "ec2Prod_instance_type" {
   default = "t2.micro"
   type = string
}


variable "ec2Prod_root_storage_size" {
   default = 15
   type = number
}


variable "ec2Prod_ami_id" {
   default = "ami-019715e0d74f695be"
   type = string
}
