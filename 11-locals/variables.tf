

variable "instance_type" {
   type = string
   default = "t3.micro"
   description = "EC2 instance type for the RoboShop MongoDB server"
}
     # Validate the provided instance type



# contains() is a Terraform function that checks whether a given value exists in a list.




variable "ami_id" {
   type = string
   default = "ami-0055977a6e828a4f4"
   description = "EC2 AMI ID for the RoboShop MongoDB server"
}


variable "project" {
   default = "roboshop"
}

variable "environment" {
   default = "dev"
}

# variable "ec2-tags" {
#   default = {
#      Name = "roboshop-dev"

#   }
  
# }


variable "cidr" {
  type        = list
  description = "CIDR block for allowing network traffic"
  default     = ["0.0.0.0/0"]
}



variable "from_port" {
  type        = number
  description = "Starting port number"
  default     = 0
}