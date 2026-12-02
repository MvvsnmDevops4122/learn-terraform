# ==================================================
# 1. Create an EC2 Instance
# ==================================================

resource "aws_instance" "provisioners" {
  ami           = "ami-0055977a6e828a4f4" # AMI ID used to launch the instance
  instance_type = "t3.micro"              # EC2 instance type

  # Attach the Security Group to the EC2 instance
  vpc_security_group_ids = [
    aws_security_group.provisioners.id
    # aws_security_group = Resource type
    # roboshop           = Local resource name
    # id                 = Security Group ID
  ]

  # --------------------------------------------------
  # Local Provisioner - Execute commands locally
  # --------------------------------------------------

  provisioner "local-exec" {
    # Get the EC2 private IP and append it to inventory.ini
    command = "echo ${self.private_ip} >> inventory.ini"
  }

  provisioner "local-exec" {
    # Display a message after instance creation
    command = "echo Instance created"
  }

  provisioner "local-exec" {
    # Execute this command when the instance is destroyed
    when    = destroy
    command = "echo Instance going to be destroying..."
  }

  # --------------------------------------------------
  # Connection Block - Connect to the remote EC2 instance
  # --------------------------------------------------

  connection {
    type        = "ssh"                # Connection type
    user        = "ec2-user"           # EC2 login username
    password    = "DevOps321"          # Password for SSH authentication
    host        = self.public_ip      # Private IP address of the EC2 instance
  }

  # --------------------------------------------------
  # Remote Provisioner - Execute commands remotely
  # --------------------------------------------------

  provisioner "remote-exec" {
    # Execute commands on the remote EC2 instance
    inline = [
      "sudo dnf install nginx -y" # Install Nginx
    ]
  }

  # EC2 instance tags
  tags = {
    Name = "roboshop-server" # EC2 instance Name tag
  }
}


# ==================================================
# 2. Create a Security Group
# ==================================================

resource "aws_security_group" "provisioners" {
  name        = "roboshop-server-sg" # Actual Security Group name in AWS
  description = "Allow all inbound and outbound traffic"

  # --------------------------------------------------
  # Ingress Rule - Incoming Traffic
  # --------------------------------------------------

  ingress {
    from_port   = 0              # Starting port number
    to_port     = 0              # Ending port number
    protocol    = "-1"           # -1 means all protocols
    cidr_blocks = ["0.0.0.0/0"]  # Allow incoming traffic from all IPv4 addresses
  }

  # --------------------------------------------------
  # Egress Rule - Outgoing Traffic
  # --------------------------------------------------

  egress {
    from_port   = 0              # Starting port number
    to_port     = 0              # Ending port number
    protocol    = "-1"           # -1 means all protocols
    cidr_blocks = ["0.0.0.0/0"]  # Allow outgoing traffic to all IPv4 addresses
  }

  # Security Group tags
  tags = {
    Name = "roboshop-server-sg" # Security Group Name tag
  }
}