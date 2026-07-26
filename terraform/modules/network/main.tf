variable "vpc_cidr" { type = string }

resource "aws_vpc" "broadcast_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = { Name = "vpc-broadcast-4k-prod" }
}

resource "aws_subnet" "public_az1" {
  vpc_id                  = aws_vpc.broadcast_vpc.id
  cidr_block              = "10.100.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = { Name = "subnet-public-4k-az1" }
}

resource "aws_subnet" "public_az2" {
  vpc_id                  = aws_vpc.broadcast_vpc.id
  cidr_block              = "10.100.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = { Name = "subnet-public-4k-az2" }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.broadcast_vpc.id
  tags   = { Name = "igw-broadcast-4k" }
}

output "vpc_id"   { value = aws_vpc.broadcast_vpc.id }
output "vpc_cidr" { value = aws_vpc.broadcast_vpc.cidr_block }