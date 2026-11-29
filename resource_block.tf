resource "aws_instance" "teflon" {
  instance_type          = var.instance_type
  ami                    = data.aws_ami.teflon.id
  vpc_security_group_ids = [aws_security_group.teflon.id]
  subnet_id              = aws_subnet.teflon.id
  key_name               = var.key
  user_data              = file("web.sh")

  lifecycle {
    create_before_destroy = false
  }
  tags = {
    Name = local.maya
  }
}

resource "aws_instance" "teflon1" {
  instance_type          = var.instance_type1
  ami                    = data.aws_ami.tony.id
  vpc_security_group_ids = [aws_security_group.tony.id]
  subnet_id              = aws_subnet.teflon1.id
  provider               = aws.europe
  key_name               = var.key1
  user_data              = file("web1.sh")

  lifecycle {
    prevent_destroy = false
  }

  tags = {
    Name = local.diana
  }
}

resource "aws_instance" "teflon2" {
  instance_type          = var.instance_type
  ami                    = data.aws_ami.teflon.id
  vpc_security_group_ids = [aws_security_group.teflon.id]
  subnet_id              = aws_subnet.teflon2.id
  key_name               = var.key

  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name = local.mickiy
  }
}

resource "aws_instance" "teflon3" {
  instance_type          = var.instance_type1
  ami                    = data.aws_ami.tony.id
  vpc_security_group_ids = [aws_security_group.tony.id]
  subnet_id              = aws_subnet.teflon3.id
  provider               = aws.europe
  key_name               = var.key1

  lifecycle {
    ignore_changes = [tags]
  }

  tags = {
    Name = local.tatam
  }
}

resource "aws_vpc" "teflon" {
  cidr_block = var.cidr_block

  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name = "maya-vpc"
  }
}

resource "aws_vpc" "tony" {
  cidr_block = var.cidr_block
  provider   = aws.europe

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "maya-vpc"
  }
}

resource "aws_security_group" "teflon" {
  name   = "teflon_sg"
  vpc_id = aws_vpc.teflon.id
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.teflon.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.teflon.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}


resource "aws_subnet" "teflon" {
  vpc_id                  = aws_vpc.teflon.id
  cidr_block              = var.pub1_cidr_block
  availability_zone       = var.az
  map_public_ip_on_launch = true

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "Pub-sub"
  }
}

resource "aws_subnet" "teflon1" {
  vpc_id                  = aws_vpc.tony.id
  cidr_block              = var.pub2_cidr_block
  provider                = aws.europe
  availability_zone       = var.az1
  map_public_ip_on_launch = true

  tags = {
    Name = "Pub-sub1"
  }
}

resource "aws_subnet" "teflon2" {
  vpc_id                  = aws_vpc.teflon.id
  cidr_block              = var.pri1_cidr_block
  availability_zone       = var.az
  map_public_ip_on_launch = false

  tags = {
    Name = "Pri-sub1"
  }
}

resource "aws_subnet" "teflon3" {
  vpc_id                  = aws_vpc.tony.id
  cidr_block              = var.pri2_cidr_block
  provider                = aws.europe
  availability_zone       = var.az1
  map_public_ip_on_launch = false

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "Pri-sub2"
  }
}

resource "aws_route_table" "teflon" {
  vpc_id = aws_vpc.teflon.id

  route {
    cidr_block = var.rt_cidr_block
    gateway_id = aws_internet_gateway.teflon.id
  }

  tags = {
    Name = "maya_rt"
  }
}

resource "aws_route_table" "tony" {
  vpc_id   = aws_vpc.tony.id
  provider = aws.europe

  route {
    cidr_block = var.rt_cidr_block
    gateway_id = aws_internet_gateway.tony.id
  }

  tags = {
    Name = "maya_rt"
  }
}

resource "aws_internet_gateway" "teflon" {
  vpc_id = aws_vpc.teflon.id

  tags = {
    Name = "diana_igw"
  }
}

resource "aws_internet_gateway" "tony" {
  vpc_id   = aws_vpc.tony.id
  provider = aws.europe

  tags = {
    Name = "diana_igw"
  }
}

resource "aws_route_table_association" "teflon" {
  subnet_id      = aws_subnet.teflon.id
  route_table_id = aws_route_table.teflon.id
}

resource "aws_route_table_association" "teflon1" {
  subnet_id      = aws_subnet.teflon1.id
  route_table_id = aws_route_table.tony.id
  provider       = aws.europe
}

resource "aws_security_group" "tony" {
  name     = "teflon_sg"
  provider = aws.europe
  vpc_id   = aws_vpc.tony.id
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
}
