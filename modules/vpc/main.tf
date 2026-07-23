resource "aws_vpc" "vpc" {
  cidr_block           = var.vpc_cidr_block
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "Terraform_VPC"
  }
}

resource "aws_subnet" "public_subnet_1a" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.public_subnet_1a_cidr_block
  map_public_ip_on_launch = true
  availability_zone       = var.az_1a

  tags = {
    Name = "Terraform_Public_subnet_1a"
  }
}

resource "aws_subnet" "public_subnet_1b" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.public_subnet_1b_cidr_block
  map_public_ip_on_launch = true
  availability_zone       = var.az_1b

  tags = {
    Name = "Terraform_Public_subnet_1b"
  }
}

resource "aws_subnet" "private_subnet_1a" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = var.private_subnet_1a_cidr_block
  availability_zone = var.az_1a

  tags = {
    Name = "Terraform_Private_subnet_1a"
  }
}

resource "aws_subnet" "private_subnet_1b" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = var.private_subnet_1b_cidr_block
  availability_zone = var.az_1b

  tags = {
    Name = "Terraform_Private_subnet_1b"
  }
}

resource "aws_subnet" "private_database_subnet_1a" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = var.private_database_subnet_1a_cidr_block
  availability_zone = var.az_1a

  tags = {
    Name = "Terraform_Private_Database_subnet_1a"
  }
}

resource "aws_subnet" "private_database_subnet_1b" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = var.private_database_subnet_1b_cidr_block
  availability_zone = var.az_1b

  tags = {
    Name = "Terraform_Private_Database_subnet_1b"
  }
}


resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "Terraform_InternetGateway"
  }
}

resource "aws_eip" "myeip_1a" {
  domain = "vpc"

  tags = {
    Name = "Terraform_EIP_1a"
  }
}

resource "aws_eip" "myeip_1b" {
  domain = "vpc"

  tags = {
    Name = "Terraform_EIP_1b"
  }
}

resource "aws_nat_gateway" "natgw_1a" {
  allocation_id = aws_eip.myeip_1a.id
  subnet_id     = aws_subnet.public_subnet_1a.id

  depends_on = [
    aws_internet_gateway.igw
  ]

  tags = {
    Name = "Terraform_NATGateway_1a"
  }
}

resource "aws_nat_gateway" "natgw_1b" {
  allocation_id = aws_eip.myeip_1b.id
  subnet_id     = aws_subnet.public_subnet_1b.id

  depends_on = [
    aws_internet_gateway.igw
  ]

  tags = {
    Name = "Terraform_NATGateway_1b"
  }
}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "Terraform_PublicRouteTable"
  }
}

resource "aws_route_table" "private_route_table_1a" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.natgw_1a.id
  }

  tags = {
    Name = "Terraform_PrivateRouteTable_1a"
  }
}

resource "aws_route_table" "private_route_table_1b" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.natgw_1b.id
  }

  tags = {
    Name = "Terraform_PrivateRouteTable_1b"
  }
}

resource "aws_route_table" "private_database_route_table" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "Terraform_PrivateDatabaseRouteTable"
  }
}




resource "aws_route_table_association" "public_RT_association_1a" {
  subnet_id      = aws_subnet.public_subnet_1a.id
  route_table_id = aws_route_table.public_route_table.id
}

resource "aws_route_table_association" "public_RT_association_1b" {
  subnet_id      = aws_subnet.public_subnet_1b.id
  route_table_id = aws_route_table.public_route_table.id
}

resource "aws_route_table_association" "private_RT_association_1a" {
  subnet_id      = aws_subnet.private_subnet_1a.id
  route_table_id = aws_route_table.private_route_table_1a.id
}

resource "aws_route_table_association" "private_RT_association_1b" {
  subnet_id      = aws_subnet.private_subnet_1b.id
  route_table_id = aws_route_table.private_route_table_1b.id
}

resource "aws_route_table_association" "private_database_RT_association_1a" {
  subnet_id      = aws_subnet.private_database_subnet_1a.id
  route_table_id = aws_route_table.private_database_route_table.id
}

resource "aws_route_table_association" "private_database_RT_association_1b" {
  subnet_id      = aws_subnet.private_database_subnet_1b.id
  route_table_id = aws_route_table.private_database_route_table.id
}