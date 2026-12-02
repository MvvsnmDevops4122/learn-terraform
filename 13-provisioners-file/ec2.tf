
resource "aws_instance" "provisioners-file" {
  ami           = "ami-0055977a6e828a4f4" 
  instance_type = "t3.micro"              

  # Attach the Security Group to the EC2 instance
  vpc_security_group_ids = [
    aws_security_group.provisioners-file.id
  ]


  provisioner "local-exec" {
    
    command = "echo ${self.private_ip} >> inventory.ini"
  }

  provisioner "local-exec" {
    
    command = "echo Instance created"
  }

  provisioner "local-exec" {
    
    when    = destroy
    command = "echo Instance going to be destroying..."
  }


  connection {
    type     = "ssh"         
    user     = "ec2-user"    
    password = "DevOps321"   
    host     = self.public_ip 
  }



  provisioner "file" {
    source      = "boot.sh"
    destination = "/tmp/boot.sh"
  }


  tags = {
    Name = "provisioners-file-server" # EC2 instance Name tag
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x  /tmp/boot.sh",
      "sudo sh /tmp/boot.sh"
    ]
  }

  provisioner "remote-exec" {
    when = destroy
    inline = [
      "sudo systemctl stop nginx"
    ]
  }
}




resource "aws_security_group" "provisioners-file" {
  name        = "provisioners-file-sg" 
  description = "Allow all inbound and outbound traffic"

  
  ingress {
    from_port   = 0              
    to_port     = 0              
    protocol    = "-1"           
    cidr_blocks = ["0.0.0.0/0"]  
  }



  egress {
    from_port   = 0              
    to_port     = 0              
    protocol    = "-1"          
    cidr_blocks = ["0.0.0.0/0"] 
  }

  tags = {
    Name = "provisioners-file-sg"
  }
}