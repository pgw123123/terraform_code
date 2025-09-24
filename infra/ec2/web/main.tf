// 단일 WEB server 구축
resource "aws_instance" "user10-web" {
    ami = "ami-077ad873396d76f6a"
    instance_type = "t2.micro"
    subnet_id = element(var.private_subnets_id,0)
    vpc_security_group_ids = ["sg-0cc2273d16e81f73c",
                              "sg-0797e18a05db500e3",
                              "sg-0a72aeea2bd731134"]
    key_name = "user10-key"
    tags = {
      Name = "user10-web"
    }
}
