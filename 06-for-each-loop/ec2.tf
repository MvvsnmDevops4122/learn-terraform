
# ==================================================
# 1. Create EC2 Instances
# ==================================================

resource "aws_instance" "roboshop" {

  for_each      = var.instances
  ami           = var.ami_id
  instance_type = var.instance_type

  # Attach the Common SG and matching Component SG
  vpc_security_group_ids = [
    aws_security_group.common.id,              # Attach Common SG to all EC2 instances
    aws_security_group.roboshop[each.key].id   # Attach matching Component SG using each.key
  ]

  tags = {
    Name = "${var.Project}-${var.environment}-${each.key}"
    # Get the current component name using each.key
  }
}


# ==================================================
# 2. Create a Common Security Group
# ==================================================

resource "aws_security_group" "common" {

  name        = "${var.Project}-${var.environment}-common-sg"
  description = "Allow all inbound traffic and all outbound traffic"

  # Ingress Rule - Incoming Traffic
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"          # Allow all protocols
    cidr_blocks = ["0.0.0.0/0"] # Allow traffic from all IPv4 addresses
  }

  # Egress Rule - Outgoing Traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"          # Allow all protocols
    cidr_blocks = ["0.0.0.0/0"] # Allow traffic to all IPv4 addresses
  }

  tags = {
    Name = "${var.Project}-${var.environment}-common-sg"
  }
}


# ==================================================
# 3. Create Component Security Groups
# ==================================================

resource "aws_security_group" "roboshop" {

  for_each = var.instances

  name        = "${var.Project}-${var.environment}-${each.key}-sg"
  description = "Allow all inbound traffic and all outbound traffic"

  # Ingress Rule - Incoming Traffic
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"          # Allow all protocols
    cidr_blocks = ["0.0.0.0/0"] # Allow traffic from all IPv4 addresses
  }

  # Egress Rule - Outgoing Traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"          # Allow all protocols
    cidr_blocks = ["0.0.0.0/0"] # Allow traffic to all IPv4 addresses
  }

  tags = {
    Name = "${var.Project}-${var.environment}-${each.key}-sg"
  }
}
