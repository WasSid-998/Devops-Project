###VPC

resource "aws_vpc" "devops_project_vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true

  tags = {
    Name = "devops_project_vpc"
  }
}

###Internet Gateway

resource "aws_internet_gateway" "devops-igw" {
    vpc_id = aws_vpc.devops_project_vpc.id

    tags = {
      Name = "devops-igw"
    }
}

###Public Subnet

resource "aws_subnet" "public_1" {
    vpc_id = aws_vpc.devops_project_vpc.id
    cidr_block = var.public_subnet_1
    availability_zone = "ap-south-1a"
    map_public_ip_on_launch = true

    tags = {
      Name = "public-subnet-1"
    }
}

resource "aws_subnet" "public_2" {
    vpc_id = aws_vpc.devops_project_vpc.id
    cidr_block = var.public_subnet_2
    availability_zone = "ap-south-1b"
    map_public_ip_on_launch = true

    tags = {
      Name = "public-subnet-2"
    }
}

###Private Subnet

resource "aws_subnet" "private_1" {
    vpc_id = aws_vpc.devops_project_vpc.id
    cidr_block = var.private_subnet_1
    availability_zone = "ap-south-1a"
    
    tags = {
      Name = "private-subnet-1"
    }
}

resource "aws_subnet" "private_2" {
  vpc_id = aws_vpc.devops_project_vpc.id
  cidr_block = var.private_subnet_2
  availability_zone = "ap-south-1b"

  tags = {
    Name = "private-subnet-2"
  }
}

###Elastic IP

resource "aws_eip" "elastic_ip_1" {
    domain = "vpc"

    tags = {
      Name = "Elastic_ip_1"
    }
}

resource "aws_eip" "elastic_ip_2" {
    domain = "vpc"

    tags = {
      Name = "Elastic_ip_2"
    }
}
###NAT Gateway

resource "aws_nat_gateway" "NAT_Gateway_1" {
    allocation_id = aws_eip.elastic_ip_1.id
    subnet_id = aws_subnet.public_1.id
    depends_on = [ aws_internet_gateway.devops-igw ]

    tags = {
      Name = "NAT_Gateway_1"
    }
}

resource "aws_nat_gateway" "NAT_Gateway_2" {
  allocation_id = aws_eip.elastic_ip_2.id
  subnet_id = aws_subnet.public_2.id
  depends_on = [ aws_internet_gateway.devops-igw ]

  tags = {
    Name = "NAT_Gateway_2"
  }
}

###Public Route Table

resource "aws_route_table" "public_routetable" {
    vpc_id = aws_vpc.devops_project_vpc.id

    tags = {
      Name = "Public_RouteTable"
    }
}

resource "aws_route" "public_route" {
    route_table_id = aws_route_table.public_routetable.id
    gateway_id = aws_internet_gateway.devops-igw.id
    destination_cidr_block = "0.0.0.0/0"
}

###Associating Public Subnets

resource "aws_route_table_association" "public_asso_1" {
    subnet_id = aws_subnet.public_1.id
    route_table_id = aws_route_table.public_routetable.id
}

resource "aws_route_table_association" "public_asso_2" {
    subnet_id = aws_subnet.public_2.id
    route_table_id = aws_route_table.public_routetable.id
}

###Private Route Table

resource "aws_route_table" "private_routetable_1" {
    vpc_id = aws_vpc.devops_project_vpc.id

    tags = {
      Name = "Private_RouteTable_1"
    }
}

resource "aws_route_table" "private_routetable_2" {
    vpc_id = aws_vpc.devops_project_vpc.id

    tags = {
      Name = "Private_RouteTable_2"
    }
}

resource "aws_route" "private_route_1" {
    route_table_id = aws_route_table.private_routetable_1.id
    nat_gateway_id = aws_nat_gateway.NAT_Gateway_1.id
    destination_cidr_block = "0.0.0.0/0"
}

resource "aws_route" "private_route_2" {
    route_table_id = aws_route_table.private_routetable_2.id
    nat_gateway_id = aws_nat_gateway.NAT_Gateway_2.id
    destination_cidr_block = "0.0.0.0/0"
}

###Associating Private Subnets

resource "aws_route_table_association" "private_asso_1" {
    subnet_id = aws_subnet.private_1.id
    route_table_id = aws_route_table.private_routetable_1.id
}

resource "aws_route_table_association" "private_asso_2" {
    subnet_id = aws_subnet.private_2.id
    route_table_id = aws_route_table.private_routetable_2.id
}