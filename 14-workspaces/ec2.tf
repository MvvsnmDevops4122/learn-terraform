

resource "aws_instance" "workspace-demo" {
  ami = data.aws_ami.name.id
  instance_type = lookup(var.instance_type, terraform.workspace)
  vpc_security_group_ids = [
    aws_security_group.workspace-demo.id
  ]
  tags = var.ec2-tags
}


resource "aws_security_group" "workspace-demo" {
  name = "workspace-demo-${terraform.workspace}"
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
    Name = "workspace-demoo-sg"
  }


  lifecycle {
    create_before_destroy = true
  }
}