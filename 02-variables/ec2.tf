
# ==================================================
# 1. Create an EC2 Instance
# ==================================================

resource "aws_instance" "roboshop-mongodb" {
  ami           = var.ami_id         # AMI ID from variables.tf
  instance_type = var.instance_type  # Instance type from variables.tf

  # Attach the Security Group to the EC2 instance
  vpc_security_group_ids = [
    aws_security_group.roboshop-mongodb.id # Security Group ID
  ]

  # Assign EC2 tags from variables.tf
  tags = var.ec2-tags
}

# ==================================================
# 2. Create a Security Group
# ==================================================

resource "aws_security_group" "roboshop-mongodb" {

  # Security Group details
  name        = "roboshop-mongodb-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"

  # ----------------------------------------------
  # Ingress Rule - Incoming Traffic
  # ----------------------------------------------

  ingress {
    from_port   = var.from_port # Starting port from variables.tf
    to_port     = 0             # Ending port number
    protocol    = "-1"          # -1 means all protocols
    cidr_blocks = var.cidr      # Allowed source IP range from variables.tf
  }

  # ----------------------------------------------
  # Egress Rule - Outgoing Traffic
  # ----------------------------------------------

  egress {
    from_port   = var.from_port # Starting port from variables.tf
    to_port     = 0             # Ending port number
    protocol    = "-1"          # -1 means all protocols
    cidr_blocks = var.cidr      # Allowed destination IP range from variables.tf
  }

  # Security Group tags
  tags = {
    Name = "roboshop-mongodb-sg"
  }
}
