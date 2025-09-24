// SSH 보안그룹
resource "aws_security_group" "user10-ssh-accept" {
    name        = "user10-ssh-accept"
    description = "security group to allow SSH access"
    vpc_id      = var.vpc_id

    ingress {
        description = "SSH from access"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        description = "Allow all outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
      Name = "user10-ssh-accept"
    }
}
// http 보안그룹
resource "aws_security_group" "user10-http-accept" {
    name        = "user10-http-accept"
    description = "security group to allow HTTP access"
    vpc_id      = var.vpc_id

    ingress {
        description = "HTTP from access"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        description = "Allow all outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
      Name = "user10-http-accept"
    }
}

// https 보안그룹
resource "aws_security_group" "user10-https-accept" {
    name        = "user10-https-accept"
    description = "security group to allow HTTPS access"
    vpc_id      = var.vpc_id

    ingress {
        description = "HTTPS from access"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        description = "Allow all outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
      Name = "user10-https-accept"
    }
}