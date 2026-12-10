resource "aws_instance" "Linux-VM" {


  ami             = var.ami
  instance_type   = var.instance_type
  key_name        = "katasserver"
  security_groups = ["default"]
  tags = {

    Name = "variable-iaac-server"
  }
}
