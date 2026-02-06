#Providers block 

terraform {
   required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~>5.92"
        }
   } 
}


provider "aws" {

region = "eu-west-2"
}

# Resource block 

resource "aws_instance" "main_instance" {
    ami = "ami-0737d2d50c7fece1b"
    instance_type = "t3.micro"
    count = 2

    tags = {
        Name = "Terraform-test"
        }
    }

    
    #Output block
     
     output "Instance_ips" {
        value = aws_instance.main_instance[*].public_ip
     }
