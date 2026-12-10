terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-west-2"
}

# Latest official Amazon Linux 2023 AMI from AWS SSM Parameter Store
data "aws_ssm_parameter" "al2023_ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# Security group allowing HTTP (port 80) for the static site and SSH (port 22) for access
resource "aws_security_group" "amazon_ec2_sg" {
  name        = "amazon-ec2-free-tier-sg"
  description = "Allow HTTP and SSH access to the Free Tier Amazon Linux EC2 instance"

  ingress {
    description = "HTTP static website access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH access (narrow to YOUR_IP/32 for stricter security)"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "amazon-ec2-free-tier-sg"
    Environment = "free-tier"
  }
}

# Free Tier Amazon Linux 2023 instance with static site user_data
resource "aws_instance" "free_tier_linux" {
  ami                    = data.aws_ssm_parameter.al2023_ami.value
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.amazon_ec2_sg.id]
  user_data              = file("${path.module}/user_data.sh")

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name        = "Amazon-EC2-FreeTier"
    Environment = "free-tier"
  }
}

output "instance_id" {
  description = "ID of the newly created EC2 instance"
  value       = aws_instance.free_tier_linux.id
}

output "public_ip" {
  description = "Public IPv4 address of the EC2 instance"
  value       = aws_instance.free_tier_linux.public_ip
}

output "website_url" {
  description = "HTTP URL for the static site once user_data finishes"
  value       = "http://${aws_instance.free_tier_linux.public_ip}"
}
