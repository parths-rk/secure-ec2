# key pair

resource "aws_key_pair" "devops_key" {

  key_name   = "devops-key"
  public_key = file(var.public_key_path)

}

#security group (firewall)

resource "aws_security_group" "ssh_sg" {
  name = "secure-ssh"

  description = "Allow SSH access"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]

  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}

#EC2 Instance

resource "aws_instance" "devops_ec2" {
  ami = var.ami_id

  instance_type          = var.instance_type
  key_name               = aws_key_pair.devops_key.key_name
  vpc_security_group_ids = [aws_security_group.ssh_sg.id]

  tags = {
    Name = "project1secureec2"

  }

}

