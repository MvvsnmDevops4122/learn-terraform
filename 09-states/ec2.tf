

# --------------------------------------------------
# 1. Create an EC2 Instance
# --------------------------------------------------

resource "aws_instance" "state-demo" {

  ami           = data.aws_ami.name.id # AMI ID used to launch the instance
  instance_type = var.instance_type             # EC2 instance type

  # Attach the Security Group to the EC2 instance
  vpc_security_group_ids = [
    aws_security_group.state-demo.id
    # aws_security_group = Resource type
    # roboshop           = Local resource name
    # id                 = Security Group ID
  ]

  # Tags help identify the EC2 instance in the AWS Console
  tags = var.ec2-tags
}




# --------------------------------------------------
# 2. Create a Security Group
# --------------------------------------------------

resource "aws_security_group" "state-demo" {

  name        = "state-demo-sg" # Actual Security Group name in AWS
  description = "Allow all inbound and outbound traffic"
  


ingress {
  from_port   = 0              # Starting port number
  to_port     = 0              # Ending port number
  protocol    = "-1"           # -1 means all protocols
  cidr_blocks = ["0.0.0.0/0"]  # Allow traffic from any IPv4 address or a specific source IP range
}


egress {
  from_port   = 0              # Starting port number
  to_port     = 0              # Ending port number
  protocol    = "-1"           # -1 means all protocols
  cidr_blocks = ["0.0.0.0/0"]  # Allow traffic to any IPv4 address
}


  # Tags are used to identify and organize AWS resources
  tags = {
    Name = "state-demo-sg-01" 
  }
  
  lifecycle {
    create_before_destroy = true
  }
}
