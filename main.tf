resource "aws_vpc" "Challenge_g4_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    name = "VPC-g4-c"
  }
}

resource "aws_subnet" "Challenge_g4_subnet" {
  vpc_id     = aws_vpc.Challenge_g4_vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    name = "subnet-g4-c"
  }
}



resource "aws_security_group" "Challenge_g4_sg" {
  name        = "EC2-Security-Group-G4-C"
  description = "Allow HTTP and SSH traffic"
  vpc_id      = aws_vpc.Challenge_g4_vpc.id

  tags = {
    Name = "EC2-Security-Group-G4-C"
  }
}


resource "aws_vpc_security_group_ingress_rule" "Challenge_g4_http" {
  security_group_id = aws_security_group.Challenge_g4_sg.id

  description = "Allow HTTP"
  ip_protocol = "tcp"
  from_port   = 80
  to_port     = 80
  cidr_ipv4   = "0.0.0.0/0"
}


resource "aws_vpc_security_group_ingress_rule" "Challenge_g4_ssh" {
  security_group_id = aws_security_group.Challenge_g4_sg.id

  description = "Allow SSH"
  ip_protocol = "tcp"
  from_port   = 22
  to_port     = 22
  cidr_ipv4   = "0.0.0.0/0"
}


data "aws_ami" "Challenge_g4_ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"]
}


resource "aws_instance" "Challenge_g4_instance" {
  ami                    = data.aws_ami.Challenge_g4_ubuntu.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.Challenge_g4_subnet.id
  vpc_security_group_ids = [aws_security_group.Challenge_g4_sg.id]

  associate_public_ip_address = true

  depends_on = [
    aws_route_table_association.Challenge_g4_association
  ]

  tags = {
    Name = "EC2-G4-C"
  }
}
