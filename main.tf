
resource "aws_vpc" "Challenge_g4_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "VPC-g4-c"
  }
}

resource "aws_subnet" "Challenge_g4_subnet" {
  vpc_id     = aws_vpc.Challenge_g4_vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "subnet-g4-c"
  }
}

resource "aws_internet_gateway" "Challenge_g4_igw" {
  vpc_id = aws_vpc.Challenge_g4_vpc.id

  tags = {
    Name = "internet_gateway_C"
  }
}

resource "aws_route_table" "Challenge_g4_route_table" {
  vpc_id = aws_vpc.Challenge_g4_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.Challenge_g4_igw.id
  }

  tags = {
    Name = "route_table_C"
  }
}

resource "aws_route_table_association" "Challenge_g4_association" {
  subnet_id      = aws_subnet.Challenge_g4_subnet.id
  route_table_id = aws_route_table.Challenge_g4_route_table.id
}
data "aws_ami" "test_ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "test_instance" {
  ami           = data.aws_ami.test_ubuntu.id
  instance_type = "t3.micro"
  subnet_id   = aws_subnet.test_subnet.id
  vpc_security_group_ids = [aws_security_group.test-sg.id]

  depends_on = [
    aws_route_table_association.test_route_table
  ]

  tags = {
    Name = "my_instance_C"
  }
}