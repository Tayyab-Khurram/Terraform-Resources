# Resources section for creating a VPC, subnets, internet gateway, and route table

resource "aws_vpc" "my_colony" {
  cidr_block = "10.0.0.0/16" # useable range for IP addresses is 10.0.0.0 - 10.0.255.255

  tags = {
    Name = "Apni-Housing-Society"
  }

  enable_dns_hostnames = true # Phonebook service on karne ke liye
  enable_dns_support   = true
}

resource "aws_internet_gateway" "my_colony_igw" {
  vpc_id = aws_vpc.my_colony.id

  tags = {
    Name = "Apni-Housing-Society-IGW"
  }
}

resource "aws_subnet" "public-market" {
  vpc_id            = aws_vpc.my_colony.id
  cidr_block        = "10.0.1.0/24" # useable range for IP addresses is 23.0.1.0 - 23.0.1.255
  availability_zone = "${var.region}a"

  tags = {
    Name = "Public-Market-Subnet"
  }
}

resource "aws_subnet" "private_residence" {
  vpc_id            = aws_vpc.my_colony.id
  cidr_block        = "10.0.2.0/24" # useable range for IP addresses is 23.0.2.0 - 23.0.2.255
  availability_zone = "${var.region}b"

  tags = {
    Name = "Private-VIP-Subnet"
  }
}

resource "aws_route_table" "my_colony_rt" {
  vpc_id = aws_vpc.my_colony.id

  route {
    cidr_block = "0.0.0.0/0" # iss ka matlab hai kay poori dunya kay liye route banay ga
    gateway_id = aws_internet_gateway.my_colony_igw.id
  }
  tags = {
    Name = "Public-Road-Signboard"
  }
}

resource "aws_route_table_association" "public-market-association" {
  subnet_id      = aws_subnet.public-market.id
  route_table_id = aws_route_table.my_colony_rt.id
}
