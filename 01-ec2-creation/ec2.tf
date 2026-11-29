### **Algorithm for Creating an EC2 Instance **

# 1. Start creating an EC2 instance.
# 2. Enter the EC2 instance name.
# 3. Select an AMI.
# 4. Select the instance type.
# 5. Select the Security Group.
# 6. Launch the EC2 instance.


# --------------------------------------------------
# 1. Create an EC2 Instance
# --------------------------------------------------

resource "aws_instance" "roboshop" {

  ami           = "ami-0055977a6e828a4f4" # AMI ID used to launch the instance
  instance_type = "t3.micro"              # EC2 instance type

  # Attach the Security Group to the EC2 instance
  vpc_security_group_ids = [
    aws_security_group.roboshop.id
    # aws_security_group = Resource type
    # roboshop           = Local resource name
    # id                 = Security Group ID
  ]

  # Tags help identify the EC2 instance in the AWS Console
  tags = {
    Name = "roboshop-server" # EC2 instance Name tag
  }
}


# Algorithm for Creating a Security Group
# 1. Start creating a Security Group.
# 2. Enter the Security Group name.
# 3. Enter the description.
# 4. Configure inbound rules (Ingress).
# 5. Configure outbound rules (Egress).
# 6. Add tags (Name tag).
# 7. Create the Security Group.


# --------------------------------------------------
# 2. Create a Security Group
# --------------------------------------------------

resource "aws_security_group" "roboshop" {

  name        = "roboshop-server-sg" # Actual Security Group name in AWS
  description = "Allow all inbound and outbound traffic"
  

# Ingress block creates an inbound rule in the Security Group to allow incoming traffic from all IPv4 addresses.
# Ingress rule: Controls incoming traffic.

ingress {
  from_port   = 0              # Starting port number
  to_port     = 0              # Ending port number
  protocol    = "-1"           # -1 means all protocols
  cidr_blocks = ["0.0.0.0/0"]  # Allow traffic from any IPv4 address or a specific source IP range
}


# Egress block creates an outbound rule in the Security Group to allow outgoing traffic from all IPv4 addresses.
# Egress rule: Controls outgoing traffic.
egress {
  from_port   = 0              # Starting port number
  to_port     = 0              # Ending port number
  protocol    = "-1"           # -1 means all protocols
  cidr_blocks = ["0.0.0.0/0"]  # Allow traffic to any IPv4 address
}


  # Tags are used to identify and organize AWS resources
  tags = {
    Name = "roboshop-server-sg" 
  }
}
