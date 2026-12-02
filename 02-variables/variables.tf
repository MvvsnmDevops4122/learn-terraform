
# --------------------------------------------------
# 1. EC2 Instance Type
# --------------------------------------------------
variable "instance_type" {
   type = string
   #default = "t3.micro"
   description = "EC2 instance type for the RoboShop MongoDB server"

     # Validate the provided instance type

validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    # Display this error message if the condition fails
    error_message = "Instance type must be t3.micro, t3.small, t3.medium, t3.large"
  }
}

# contains() is a Terraform function that checks whether a given value exists in a list.


# --------------------------------------------------
# 2. EC2 AMI ID
# --------------------------------------------------

variable "ami_id" {
   type = string
   default = "ami-0055977a6e828a4f4"
   description = "EC2 AMI ID for the RoboShop MongoDB server"
}

# --------------------------------------------------
# 3. EC2 Tags
# --------------------------------------------------

variable "ec2-tags" {
  type = map
  default = {
     Name = "roboshop-mongodb-server"
     Project     = "Roboshop"
     Terraform   = "true"
     Environment = "dev"
     Component   = "mongodb"
  }
  
}

# --------------------------------------------------
# 4. CIDR Block
# --------------------------------------------------

variable "cidr" {
  type        = list
  description = "CIDR block for allowing network traffic"
  default     = ["0.0.0.0/0"]
}

# --------------------------------------------------
# 5. From Port
# --------------------------------------------------

variable "from_port" {
  type        = number
  description = "Starting port number"
  default     = 0
}