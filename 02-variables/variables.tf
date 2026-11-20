variable "ami_id" {
  type        = string
  #default     = "ami-0055977a6e828a4f4"
  description = "AMI ID of the EC2 instance"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "instance type of the EC2 instance"

  validation {
    condition     = contains(["t3.small", "t3.micro", "t3.medium"], var.environment)
    error_message = "Environment must be dev, uat, or prod."
  }
}


variable "ec2_tags" {
  type        = map
  default     = {
    Name = "roboshop-mongodb"  # Name tag for EC2 instance
    Environment = "dev"
    Terraform = "true"
    Project = "Roboshop"
    Component= "Mongodb"
  }
  description = "instance type of the EC2 instance"
}

variable "cidr_blocks" {
  type = list
  default = ["0.0.0.0/0"]
}

variable "from_port" {
  type = number
  #default = 0
}
  
  