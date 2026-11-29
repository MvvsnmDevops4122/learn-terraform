# Create an EC2 instance
resource "aws_instance" "conditions" {
  ami = "ami-0055977a6e828a4f4" # AMI ID for the EC2 instance

  # Select instance type based on the environment
  # If environment is dev, use t3.micro; otherwise, use t3.medium
  instance_type = var.environment == "dev" ? "t3.micro" : "t3.medium"

  # Attach the security group to the EC2 instance
  vpc_security_group_ids = [aws_security_group.conditions.id]

  # Add tags to the EC2 instance
  tags = {
    Name = "roboshop-conditions"
  }
}

# Create a Security Group
resource "aws_security_group" "conditions" {
  name        = "roboshop-conditions-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"

  # Allow all inbound traffic
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Add tags to the Security Group
  tags = {
    Name = "roboshop-conditions"
  }
}