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
