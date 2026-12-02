

resource "aws_instance" "tfvars-demo" {
  ami = data.aws_ami.name.id
  instance_type = var.instance_type
  vpc_security_group_ids = [
    aws_security_group.tfvars.id
  ]
  tags = var.ec2-tags
}


resource "aws_security_group" "tfvars" {
  name = "tfvars-${var.environment}-sg"
  description = "Allow all inbound and outbound traffic"

  ingress {

    from_port = 0
    to_port   = 0
    protocol  = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {

    from_port = 0
    to_port   = 0
    protocol  = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "tfvars-${var.environment}-sg"
  }


  lifecycle {
    create_before_destroy = true
  }
}