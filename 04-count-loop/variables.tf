variable "environment" {
   default = "dev"
}

variable "Project" {
   default = "roboshop"
}

variable "component" {
  default = "mongodb"
}

variable "instance_type" {
   type = string
   default = "t3.micro"
   description = "EC2 instance type for the RoboShop MongoDB server"
}


variable "ami_id" {
   type = string
   default = "ami-0055977a6e828a4f4"
   description = "EC2 AMI ID for the RoboShop MongoDB server"
}


variable "instances" {
  type = list
  default = ["mongodb", "redis", "rabbitmq", "mysql", "catalogue", "user", "cart",  "shipping", "payment", "frontend"]
}

variable "zone_id" {
  default = "Z076746614D87GD4SF3TG"
}

variable "domain_name" {
   default = "mvvsnm.online"
}
