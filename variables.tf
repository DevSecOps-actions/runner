variable "project" {
    default = "roboshop"
}
variable "environment" {
    default = "dev"
}
variable "bastion_tags" {
    type = map
    default = {}
}
variable "aws_route53_zone" {
    default = "daws86s-akhil.shop"
}

variable "component" {
    type = string
    default = "catalogue"
}

variable "mutability" {
    default = "MUTABLE"
  
}