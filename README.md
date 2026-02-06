 Terraform Project Amazon EC2 V1

 # What I built 

 Terraform project that deploys 2 amazon EC2 instances via Infrastructure as code and also outputs their IPs.

 # Next steps 
 -  In this same repo tweak the code to add security groups and ssh , add change log section to reflect this.

 # What I learned 

- Started using # to label code in order to reinforce my understanding of specific blocks and 

-  Instance type = server size, (micro,large etc)

- AMI = Amazon machine image (Operating system), grab ID from aws console ; reigon specific

- Count attribute can be used in terraform to deploy multiple instances at once

-  Breaking down "output "Instance_ips" {
        value = aws_instance.main_instance[*].public_ip"

        - Output Variable with the label Instance_ips

        - Value of it is in AWS_instance resource with label main_instance

        - [*] refers to all created instances , [0] [1] etc for specific instances or if count = 1 not needed

        - .publicip is the data we want to display from this     

 # Errors 

 - Error: creating t2.micro EC2 Instance: operation error EC2,The specified instance type is not eligible for Free Tier.

 Fix : Used a t.3 micro which is elligible under free tier

-  Quotes missing from different strings causing them to not function as intended EG AMI,Region value 

