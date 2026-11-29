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
  type = map
  default = {
    mongodb = {
      instance_type = "t3.micro"
      port_no = 27017
    }
    redis = {
      instance_type = "t3.micro"
      port_no = 6379
    }
    rabbitmq = {
      instance_type = "t3.micro"
      port_no = 5672
    }
    mysql = {
      instance_type = "t3.small"
      port_no = 3306
    }
    catalogue = {
      instance_type = "t3.micro"
      port_no = 8080
    }
    user = {
      instance_type = "t3.micro"
      port_no = 8080
    }
    cart = {
      instance_type = "t3.micro"
      port_no = 8080
    }
    shipping = {
      instance_type = "t3.micro"
      port_no = 8080
    }
    payment = {
      instance_type = "t3.micro"
      port_no = 8080
    }
    frontend = {
      instance_type = "t3.micro"
      port_no = 80
    }
  }
  
}

variable "zone_id" {
  default = "Z076746614D87GD4SF3TG"
}

variable "domain_name" {
   default = "mvvsnm.online"
}

