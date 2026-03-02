provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "devops_server" {
  ami           = "ami-051a31ab2f4d498f5"
  instance_type = "t3.micro"
  key_name      = "my-key"
  subnet_id     = "subnet-069eb2ea8c1b6abd6"

  associate_public_ip_address = true

  tags = {
    Name = "DevOps-Lab-Server"
  }
}
