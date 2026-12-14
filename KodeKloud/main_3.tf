resource "aws_vpc" "xfusion-vpc" {
  region = "us-east-1"
  cidr_block = "0.0.0.0/0"

  tags = {
    Name = "xfusion-vpc"
  }
}