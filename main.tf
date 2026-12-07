resource "aws_vpc" "Challenge_g4_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "challenge-g4-vpc"
  }
}

resource "aws_security_group" "challenge_g4_sg" {
  name        = "challenge-g4-sg"
  description = "Security group du challenge Terraform G4"
  vpc_id      = aws_vpc.Challenge_g4_vpc.id

  tags = {
    Name = "sg-challenge-g4-c"
  }
}

# SSH
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.challenge_g4_sg.id
  description       = "SSH depuis mon IP"
  cidr_ipv4         = var.admin_ip
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

# HTTP
resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.challenge_g4_sg.id
  description       = "HTTP public"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

# Sortie autorisee
resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.challenge_g4_sg.id
  description       = "Tout le trafic sortant"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
