output "ec2_vm_public_ip" {
  value = aws_instance.Linux-VM.public_ip
}
