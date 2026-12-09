provider "aws" {

  region = "eu-west-2"
}

resource "aws_instance" "linux-vm" {

  ami             = "ami-0ed9b78fb484e8914"
  instance_type   = "t3.micro"
  key_name        = "katasserver"
  security_groups = ["default"]
  user_data       = ("installApache2.sh")
  tags = {

    Name = "katas-terraform-server"
  }
}
