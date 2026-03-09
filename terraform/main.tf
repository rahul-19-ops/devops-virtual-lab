provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "lab_sg" {
  name        = "devops_lab_sg_auto"
  description = "Allow SSH and HTTP traffic"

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

resource "aws_instance" "devops_server" {
  ami           = "ami-05024c2628f651b80"
  instance_type = "t3.micro"
  key_name      = "devops-lab-key-auto"
  vpc_security_group_ids = [aws_security_group.lab_sg.id]

  tags = {
    Name = "DevOps-Lab-Server"
  }
}

output "public_ip" {
  value = aws_instance.devops_server.public_ip
}
