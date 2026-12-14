resource "tls_private_key" "datacenter" {
  algorithm = "RSA"
  rsa_bits = 4096
}

resource "aws_key_pair" "keypair" {
  key_name = "datacenter-kp"
  public_key = tls_private_key.datacenter.public_key_openssh
}

data "aws_vpc" "default" {
  default = true
}

data "aws_security_group" "default" {
  vpc_id = data.aws_vpc.default.id

  filter {
    name   = "group-name"
    values = ["default"]
  }
}

resource "aws_instance" "datacenter-ec2" {
  ami = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  key_name = aws_key_pair.keypair.key_name
  vpc_security_group_ids = [data.aws_security_group.default.id]
  tags = {
    Name = "datacenter-ec2"
  }
}