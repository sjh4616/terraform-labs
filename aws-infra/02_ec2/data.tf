# 1. VPC data source
data "aws_vpc" "vpc" {
  filter {
    name   = "tag:Name"
    values = ["${var.prefix}-vpc"]
  }
}

# 2. Public Subnet data source
data "aws_subnet" "public_subnet_1" {
  filter {
    name   = "tag:Name"
    values = ["${var.prefix}-public-subnet-1"]
  }
}

# 3. Security Group data source
# 3-1. SSH Security Group
data "aws_security_group" "ssh_sg" {
  filter {
    name   = "tag:Name"
    values = ["${var.prefix}-ssh"]
  }
}
# 3-2. WEB Security Group
data "aws_security_group" "web_sg" {
  filter {
    name   = "tag:Name"
    values = ["${var.prefix}-web"]
  }
}
