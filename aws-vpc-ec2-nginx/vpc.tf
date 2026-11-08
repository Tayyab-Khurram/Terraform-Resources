resource "aws_vpc" "my_colony" {
  cidr_block = var.vpc_cidr # default 10.0.0.0/16: usable range 10.0.0.0 - 10.0.255.255

  tags = {
    Name = "Apni_Housing_Society"
  }

  enable_dns_hostnames = true # Gives instances in the VPC DNS hostnames
  enable_dns_support   = true
}

resource "aws_internet_gateway" "my_colony_igw" {
  vpc_id = aws_vpc.my_colony.id

  tags = {
    Name = "Apni_Housing_Society_IGW"
  }
}

resource "aws_subnet" "public_market" {
  vpc_id            = aws_vpc.my_colony.id
  cidr_block        = var.public_subnet_cidr # default 10.0.1.0/24: usable range 10.0.1.0 - 10.0.1.255
  availability_zone = "${var.region}a"

  tags = {
    Name = "Public_Market_Subnet"
  }
}

resource "aws_subnet" "private_residence" {
  vpc_id            = aws_vpc.my_colony.id
  cidr_block        = var.private_subnet_cidr # default 10.0.2.0/24: usable range 10.0.2.0 - 10.0.2.255
  availability_zone = "${var.region}b"

  tags = {
    Name = "Private_VIP_Subnet"
  }
}

resource "aws_route_table" "my_colony_rt" {
  vpc_id = aws_vpc.my_colony.id

  route {
    cidr_block = "0.0.0.0/0" # iss ka matlab hai kay poori dunya kay liye route banay ga
    gateway_id = aws_internet_gateway.my_colony_igw.id
  }
  tags = {
    Name = "Public_Road_Signboard"
  }
}

resource "aws_route_table_association" "public_market_association" {
  subnet_id      = aws_subnet.public_market.id
  route_table_id = aws_route_table.my_colony_rt.id
}
