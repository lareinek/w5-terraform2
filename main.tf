# this is the code for vpc

resource "aws_vpc" "My-aws_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "terraform-vpc"
    env = "Dev"
 }
}

# internet gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.My-aws_vpc.id

  tags = {
    Name = "Terraform-IGW"
  }
}
# subnet creation
resource "aws_subnet" "public1" {
  vpc_id     = aws_vpc.My-aws_vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "terraform-public-sub1"
  }
}

resource "aws_subnet" "public2" {
  vpc_id     = aws_vpc.My-aws_vpc.id
  cidr_block = "10.0.2.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "terraform-public-sub2"
  }
}
 # Subnet creation private
resource "aws_subnet" "private1" {
  vpc_id     = aws_vpc.My-aws_vpc.id
  cidr_block = "10.0.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "terraform-private-sub1"
  }
}

resource "aws_subnet" "private2" {
  vpc_id     = aws_vpc.My-aws_vpc.id
  cidr_block = "10.0.4.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "terraform-private-sub2"
  }
}
