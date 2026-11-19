# Create an EC2 instance

resource "aws_instance" "mongodb" {

  instance_type = var.instance_type   # EC2 instance type
  ami = var.ami_id  # AMI ID used to launch the instance

  vpc_security_group_ids = [aws_security_group.mongodb.id] # Attach security group to EC2(list)

  tags = var.ec2_tags
}


# Create a Security Group
resource "aws_security_group" "mongodb" {

  name        = "mongodb"                        # Security group name
  description = "Allow all inbound and outbound traffic"

  # Allow all inbound traffic
  ingress {
    from_port   = var.from_port                         # Starting port
    to_port     = 0                          # Ending port
    protocol    = "-1"                       # All protocols
    cidr_blocks = var.cidr_blocks              # Allow from any IP address
  }

  # Allow all outbound traffic
  egress {
    from_port   = var.from_port                          # Starting port
    to_port     = 0                          # Ending port
    protocol    = "-1"                       # All protocols
    cidr_blocks = var.cidr_blocks               # Allow to any IP address
  }

  tags = {
    Name = "roboshop-web"                    # Name tag for Security Group
  }
}

