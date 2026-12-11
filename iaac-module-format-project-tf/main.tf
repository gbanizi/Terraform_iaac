module "my_ec2" {
  source = "./modules/ec2"

  ami = "ami-03980b139c5acd573"
}

module "my_s3" {
  source = "./modules/s3"
}
