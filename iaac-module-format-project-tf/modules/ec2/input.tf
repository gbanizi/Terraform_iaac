variable "ami" {
  description = "Amazon image info"
  type        = string
}

variable "instance_type" {
  description = "Type of instance"
  default     = "t3.micro"
}
