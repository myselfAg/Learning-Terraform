# Provision EC2 instance
resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  vpc_security_group_ids = [
    "sg-359f761f5202fbda7"
  ]

  tags = {
    Name = "xfusion-ec2"
  }
}

resource "aws_ami_from_instance" "xfusion-ec2-ami" {
  name = "xfusion-ec2-ami"
  source_instance_id = aws_instance.ec2.id
  tags = {
    Name = "xfusion-ec2-ami"
  }
}