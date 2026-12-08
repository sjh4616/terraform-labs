# 1. VPC data source
data "aws_vpc" "vpc" {
  filter {
    name   = "tag:Name"
    values = ["${var.prefix}-vpc"]
  }
}

# 2. Public Subnet data source
data "aws_subnets" "public_subnets" {
  filter {
    name   = "tag:Name"
    values = ["${var.prefix}-public-subnet-*"]
  }
}

# 3. Security Group data source
data "aws_security_group" "web_sg" {
  filter {
    name   = "tag:Name"
    values = ["${var.prefix}-web"]
  }
}

# 4. 인증서 조회
data "aws_acm_certificate" "cert" {
  domain   = var.domain_name
  statuses = ["ISSUED"]
  most_recent = true
}