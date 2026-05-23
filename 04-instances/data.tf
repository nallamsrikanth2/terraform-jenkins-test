data "aws_ssm_parameter" "allow_ssh_sg_id" {
  name = "/${var.project_name}/${var.environment}/allow_ssh"
}

data "aws_ssm_parameter" "public_subnet_id" {
  name = "/${var.project_name}/${var.environment}/public_subnet_ids"
}

data "aws_ssm_parameter" "iam_role" {
  name ="/${var.project_name}/${var.environment}/iam_role"
}


data "aws_ami" "ami_info" {
  most_recent      = true
  owners           = ["973714476881"]

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}