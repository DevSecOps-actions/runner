locals {
  ami_id = data.aws_ami.data_source.id
  zone_id = data.aws_route53_zone.zone_id.id
  sonarami = data.aws_ami.sonarqube.id
  common_tags = {
    Project = var.project
    Environment = var.environment
    Terraform = "True"
  }
}