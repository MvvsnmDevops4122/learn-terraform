
# ==================================================
# 1. Create EC2 Instances
# ==================================================

resource "aws_instance" "roboshop" {
  #count         =10 (0,1,2,3,4,5,6,7,8,9)
  count         = length(var.instances) # Create one EC2 instance for each list item
  ami           = var.ami_id
  instance_type = var.instance_type

  # Attach the Common Security Group and matching Component Security Group
  vpc_security_group_ids = [
    aws_security_group.common.id,                  # Attach the same Common SG to all EC2 instances
    aws_security_group.roboshop[count.index].id    # Attach the matching Component SG using count.index
  ]

  tags = {
    Name = "${var.Project}-${var.environment}-${var.instances[count.index]}"
    # Get the current component name from the list using count.index
  }
}

#===========
# Output
#===========

# aws_instance.roboshop[0]
# aws_instance.roboshop[1]
# ...
# aws_instance.roboshop[9]

# Output of instance is list.


# ==================================================
# 2. Create a Common Security Group
# ==================================================

resource "aws_security_group" "common" {

  # Security Group details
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
  #count = 10
  count = length(var.instances) # Create one Security Group for each list item

  name        = "${var.Project}-${var.environment}-${var.instances[count.index]}-sg" 
  # roboshop-dev-mongodb-sg
  # roboshop-dev-redis-sg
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
    Name = "${var.Project}-${var.environment}-${var.instances[count.index]}-sg"
  }
}

#===========
# Output
#===========

# aws_security_group.roboshop[0]
# aws_security_group.roboshop[1]
# ...
# aws_security_group.roboshop[9]

# Output of security groups is list.

# ==================================================
# Important Points
# ==================================================

# length(var.instances) → Gets the number of items in the list.
# count.index → Gets the current resource index (0, 1, 2, ...).
# var.instances[count.index] → Gets the current component name.
# aws_security_group.common.id → Gets the Common Security Group ID.
# aws_security_group.roboshop[count.index].id → Gets the matching Component Security Group ID.