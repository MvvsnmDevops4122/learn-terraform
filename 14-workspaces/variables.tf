
variable "instance_type" {
   type = map
   default = {
    dev = "t3.micro"
    uat = "t3.small"
    prod = "t3.medium"
   }
}



variable "ec2-tags" {
  type = map
  default = {
     Name = "workspace-demo-server"
     Project     = "Roboshop"
     Terraform   = "true"
     Environment = "dev"
     Component   = "mongodb"
  }
  
}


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