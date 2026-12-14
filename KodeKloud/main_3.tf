resource "aws_vpc" "xfusion-vpc" {
  cidr_block = "0.0.0.0/0"

  tags = {
    Name = "xfusion-vpc"
  }
}