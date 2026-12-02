# --------------------------------------------------
# 1. Create an EC2 Instance
# --------------------------------------------------

resource "aws_instance" "state-demo" {

  # AMI ID used to launch the EC2 instance
  # data.aws_ami.name.id retrieves the AMI ID from the AWS AMI data source
  ami = data.aws_ami.name.id

  # Instance type defines the CPU, memory, and computing capacity
  # The value is taken from the instance_type variable
  instance_type = var.instance_type

  # Attach the Security Group to the EC2 instance
  vpc_security_group_ids = [
    aws_security_group.state-demo.id

    # aws_security_group = Resource type
    # state-demo         = Local resource name
    # id                 = Security Group ID
  ]

  # Tags help identify and organize the EC2 instance in AWS
  # Values are taken from the ec2-tags variable
  tags = var.ec2-tags
}


# --------------------------------------------------
# 2. Create a Security Group
# --------------------------------------------------

resource "aws_security_group" "state-demo" {

  # Actual Security Group name that appears in AWS
  name = "state-demo-sg"

  # Description explains the purpose of the Security Group
  description = "Allow all inbound and outbound traffic"

  # --------------------------------------------------
  # 2.1 Inbound Rules (Ingress)
  # --------------------------------------------------

  ingress {

    # Starting port number
    from_port = 0

    # Ending port number
    to_port = 0

    # -1 means all protocols (TCP, UDP, ICMP, etc.)
    protocol = "-1"

    # Allow inbound traffic from any IPv4 address
    # 0.0.0.0/0 means all IPv4 addresses
    cidr_blocks = ["0.0.0.0/0"]
  }

  # --------------------------------------------------
  # 2.2 Outbound Rules (Egress)
  # --------------------------------------------------

  egress {

    # Starting port number
    from_port = 0

    # Ending port number
    to_port = 0

    # -1 means all protocols
    protocol = "-1"

    # Allow outbound traffic to any IPv4 address
    # 0.0.0.0/0 means all IPv4 addresses
    cidr_blocks = ["0.0.0.0/0"]
  }

  # --------------------------------------------------
  # 2.3 Security Group Tags
  # --------------------------------------------------

  # Tags help identify and organize the Security Group
  tags = {
    # Name is the tag key
    # state-demo-sg-01 is the tag value
    Name = "state-demo-sg-01"
  }

  # --------------------------------------------------
  # 2.4 Lifecycle Rule
  # --------------------------------------------------

  lifecycle {

    # Create the new Security Group before destroying
    # the existing Security Group during replacement
    create_before_destroy = true
  }
}