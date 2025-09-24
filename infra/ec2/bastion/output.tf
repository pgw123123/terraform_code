output "user10-public-ip" {
  value = aws_instance.user10-bastion.public_ip
}