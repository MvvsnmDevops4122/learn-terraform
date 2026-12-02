# ==================================================
# 1. Create an EC2 Instance
# ==================================================

resource "aws_instance" "locals" {
  ami           = var.ami_id
  instance_type = local.instance_type

  # Attach the Security Group to the EC2 instance
  vpc_security_group_ids = [
    aws_security_group.locals.id
  ]

  # Assign EC2 tags from locals
  tags = local.ec2_tags
}


# ==================================================
# 2. Create a Security Group
# ==================================================

resource "aws_security_group" "locals" {
  name        = "locals-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"

  # ----------------------------------------------
  # Ingress Rule - Incoming Traffic
  # ----------------------------------------------

  ingress {
    from_port   = var.from_port
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidr
  }

  # ----------------------------------------------
  # Egress Rule - Outgoing Traffic
  # ----------------------------------------------

  egress {
    from_port   = var.from_port
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidr
  }

  # Security Group tags
  tags = {
    Name = "locals-sg"
  }
}