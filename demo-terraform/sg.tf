resource "aws_security_group" "roboshop-security-group" {

  name = "roboshop-server-sg"

  # Ingress rule: Controls incoming traffic
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Egress rule: Controls outgoing traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Tags are used to identify and organize AWS resources
  tags = {
    Name = "roboshop-server-sg"
  }
}