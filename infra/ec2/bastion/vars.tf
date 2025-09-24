variable "region" {
  type    = string
  default = "ap-northeast-2"
}

variable "vpc_id" {
  default = "vpc-055c3cc1a25e7d0a5"
  type = string
}

variable "public_subnets_id" {
  default = ["subnet-00f257c7cd84f31fd","subnet-03370d6ae70898030"]
  type = list(string)
}

variable "private_subnets_id" {
  default = ["subnet-0b9ca360fc7bed867","subnet-0557269c5854bc14e"]
  type = list(string)
}


