output "vpc_id" {
  value       = aws_vpc.user10-vpc.id
  description = "vpc아이디 값"
}
output "public01_id" {
  value = aws_subnet.user10-public01.id
}
output "public02_id" {
  value = aws_subnet.user10-public02.id
}
output "private01_id" {
  value = aws_subnet.user10-private01.id
}
output "private02_id" {
  value = aws_subnet.user10-private02.id
}