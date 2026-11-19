# Create an EC2 instance
resource "aws_instance" "web" {

  instance_type = "t3.micro"   # EC2 instance type
  ami           = "ami-0055977a6e828a4f4"  # AMI ID used to launch the instance

  vpc_security_group_ids = [aws_security_group.web.id] # Attach security group to EC2(list)

  tags = {
    Name = "roboshop-web"  # Name tag for EC2 instance
  }
}

# Create a Security Group
resource "aws_security_group" "web" {

  name        = "web"                        # Security group name
  description = "Allow all inbound and outbound traffic"

  # Allow all inbound traffic
  ingress {
    from_port   = 0                          # Starting port
    to_port     = 0                          # Ending port
    protocol    = "-1"                       # All protocols
    cidr_blocks = ["0.0.0.0/0"]              # Allow from any IP address
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0                          # Starting port
    to_port     = 0                          # Ending port
    protocol    = "-1"                       # All protocols
    cidr_blocks = ["0.0.0.0/0"]              # Allow to any IP address
  }

  tags = {
    Name = "roboshop-web"                    # Name tag for Security Group
  }
}

