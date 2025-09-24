// bastion Server 구축
resource "aws_instance" "user10-bastion" {
    ami = "ami-077ad873396d76f6a"
    instance_type = "t2.micro"
    subnet_id = element(var.public_subnets_id,0)
    vpc_security_group_ids = ["sg-0cc2273d16e81f73c"]
    associate_public_ip_address = true
    key_name = "user10-key"
    tags = {
      Name = "user10-bastion"
    }
}   