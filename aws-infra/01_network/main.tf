# 1. VPC 생성
resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr_block

  tags = {
    Name = "${var.prefix}-vpc"
  }
}

# 2. Public Subnet 생성
resource "aws_subnet" "public_subnet" {
  count            = length(var.public_subnet_cidr_block)  
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = var.public_subnet_cidr_block[count.index]
  availability_zone = var.availability_zone[count.index]
  tags = {
    Name = "${var.prefix}-public-subnet-${count.index + 1}"
  }
}

# 3. Private Subnet 생성
resource "aws_subnet" "private_subnet" {
  count            = length(var.private_subnet_cidr_block)  
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = var.private_subnet_cidr_block[count.index]
  availability_zone = var.availability_zone[count.index]
  tags = {
    Name = "${var.prefix}-private-subnet-${count.index + 1}"
  }
}

# 4. Internet Gateway 생성 
