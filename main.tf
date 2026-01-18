# Create jenkins server

resource "aws_instance" "runner" {
  ami           = local.ami_id
  instance_type = "t2.small"
  #vpc_security_group_ids = [ local.bastion ]
  #subnet_id = local.public_subnet_ids
  user_data = file("runner.sh")

  root_block_device {
    volume_size = 50
    volume_type = "gp3"
    delete_on_termination = true
    encrypted = false
  }

  tags = merge(
    var.bastion_tags,
    local.common_tags,{
        Name = "Runner" # roboshop-dev 
    }
  )
}


# resource "aws_instance" "Sonar" {
#   ami           = local.sonarami
#   instance_type = "t3.large"
#   key_name = "end"
#   #vpc_security_group_ids = [ local.bastion ]
#   #subnet_id = local.public_subnet_ids
#   #user_data = file("bastion-agent.sh")
#   #iam_instance_profile = aws_iam_instance_profile.session_profile.name

#   root_block_device {
#     volume_size = 20
#     volume_type = "gp3"
#     delete_on_termination = true
#     encrypted = false
#   }

#   tags = merge(
#     var.bastion_tags,
#     local.common_tags,{
#         Name = "Sonar" # roboshop-dev 
#     }
#   )
# }

# create ROute53 record for jenkins server

# resource "aws_route53_record" "runner" {
#   zone_id = local.zone_id
#   name    = "jenkins.${var.aws_route53_zone}"
#   type    = "A"
#   ttl     = 1
#   records = [aws_instance.Jenkins.public_ip]
# }

# Create route53 record for agent server

# resource "aws_route53_record" "Agent" {
#   zone_id = local.zone_id
#   name    = "agent.${var.aws_route53_zone}"
#   type    = "A"
#   ttl     = 1
#   records = [aws_instance.Agent.public_ip]
# }

# resource "aws_route53_record" "Sonar" {
#   zone_id = local.zone_id
#   name    = "sonar.${var.aws_route53_zone}"
#   type    = "A"
#   ttl     = 1
#   records = [aws_instance.Sonar.public_ip]
# }


# # create ECR to store images

# resource "aws_ecr_repository" "ECR" {
#   name                 = "${var.project}/${var.component}"
#   image_tag_mutability = var.mutability

#   image_scanning_configuration {
#     scan_on_push = false
#   }
# }

# resource "aws_iam_role" "session_manager" {
#   name = "session-manager"

#   # Terraform's "jsonencode" function converts a
#   # Terraform expression result to valid JSON syntax.
#   assume_role_policy = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Action = "sts:AssumeRole"
#         Effect = "Allow"
#         Sid    = ""
#         Principal = {
#           Service = "ec2.amazonaws.com"
#         }
#       },
#     ]
#   })

#   tags = {
#     tag-key = "session"
#   }
# }

# resource "aws_iam_policy" "policy" {
#   name        = "session-manager"
#   description = "Access to instances through session manager"

#   # Terraform's "jsonencode" function converts a
#   # Terraform expression result to valid JSON syntax.
#   policy = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Action = [
#           "ec2:StartInstances",
#           "ec2:StopInstances",
#           "ec2:RebootInstances",
#           "ec2:TerminateInstances"
#         ]
#         Effect   = "Allow"
#         Resource = "*"
#       },
#     ]
#   })
# }

# resource "aws_iam_policy_attachment" "session-attach" {
#   name       = "session-attachment"
#   roles = [aws_iam_role.session_manager.name]
#   policy_arn = aws_iam_policy.policy.arn
# }

# resource "aws_iam_instance_profile" "session_profile" {
#   name = "session-profile"
#   role = aws_iam_role.session_manager.name
# }