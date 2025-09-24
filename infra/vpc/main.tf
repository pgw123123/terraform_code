resource "aws_vpc" "user10-vpc" {
  cidr_block = var.cidr_block

  tags = {
    Name = "user10-vpc"
  }
}

# subnet 생성
resource "aws_subnet" "user10-public01" {
  vpc_id            = aws_vpc.user10-vpc.id
  cidr_block        = var.public_subnet_cidr[0]
  availability_zone = var.azs[0]

  tags = {
    Name = "user10-public01"
  }
}

resource "aws_subnet" "user10-public02" {
  vpc_id            = aws_vpc.user10-vpc.id
  cidr_block        = var.public_subnet_cidr[1]
  availability_zone = var.azs[1]

  tags = {
    Name = "user10-public02"
  }
}
resource "aws_subnet" "user10-private01" {
  vpc_id            = aws_vpc.user10-vpc.id
  cidr_block        = var.private_subnet_cidr[0]
  availability_zone = var.azs[0]

  tags = {
    Name = "user10-private01"
  }
}

resource "aws_subnet" "user10-private02" {
  vpc_id            = aws_vpc.user10-vpc.id
  cidr_block        = var.private_subnet_cidr[1]
  availability_zone = var.azs[1]

  tags = {
    Name = "user10-private02"
  }
}
#인터넷 게이트웨이 생성
resource "aws_internet_gateway" "user10-igw" {
  vpc_id = aws_vpc.user10-vpc.id

  tags = {
    Name = "user10-igw"
  }
}

resource "aws_eip" "user10-eip" {
  domain     = "vpc"
  depends_on = [aws_internet_gateway.user10-igw]
  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name = "user10-eip"
  }
}

resource "aws_nat_gateway" "user10-nat-gw" {
  allocation_id = aws_eip.user10-eip.id
  subnet_id     = aws_subnet.user10-public01.id
  depends_on    = [aws_internet_gateway.user10-igw]
  tags = {
    Name = "user10-nat-gw"
  }
}
// 라우팅 테이블 생성 
resource "aws_default_route_table" "user10-public-rt" {
  default_route_table_id = aws_vpc.user10-vpc.default_route_table_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.user10-igw.id
  }
  tags = {
    Name = "user10-public-rt"
  }
}
// 퍼블릭 서브넷과 라우트 테이블연결
resource "aws_route_table_association" "user10-public01-rt-assoc" {
  subnet_id = aws_subnet.user10-public01.id
  route_table_id = aws_default_route_table.user10-public-rt.id
}
resource "aws_route_table_association" "user10-public02-rt-assoc" {
  subnet_id = aws_subnet.user10-public02.id
  route_table_id = aws_default_route_table.user10-public-rt.id
}
// private Route Table 생성
resource "aws_route_table" "user10-private-rt" {
  vpc_id = aws_vpc.user10-vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.user10-nat-gw.id
  }
  tags = {
    Name = "user10-private-rt"
  }
}

//Private subnet 과 Private Route Table 연결
resource "aws_route_table_association" "user10-private01-rt-assoc" {
  subnet_id = aws_subnet.user10-private01.id
  route_table_id = aws_route_table.user10-private-rt.id
}
resource "aws_route_table_association" "user10-private02-rt-assoc" {
  subnet_id = aws_subnet.user10-private02.id
  route_table_id = aws_route_table.user10-private-rt.id
}