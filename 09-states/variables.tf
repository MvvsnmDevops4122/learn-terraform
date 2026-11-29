
variable "instance_type" {
   type = string
   default = "t3.small"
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
# 3. EC2 Tags
# --------------------------------------------------

variable "ec2-tags" {
  type = map
  default = {
     Name = "state-demo-remote-server"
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