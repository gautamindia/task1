provider "aws" {
  region = "ap-south-1"
}

resource "aws_security_group" "web_sg" {
  name = "web-security-group"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web1" { 
  ami                    = var.ami_id
  instance_type          = var.instance_type

  vpc_security_group_ids = [aws_security_group.web_sg.id]

  user_data = file("userdata1.sh")

  tags = {
    Name = "WebServer-1"
  }
}

resource "aws_instance" "web2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  user_data = file("userdata2.sh")

  tags = {
    Name = "WebServer-2"
  }
}