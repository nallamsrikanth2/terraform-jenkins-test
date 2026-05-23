module "allow_ssh" {
    source = "../../terraform-jenkins/02-sg"
    project_name = var.project_name
    environment = var.environment
    common_tags = var.common_tags
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    description = "create the allow_ssh"
    sg_name = "allow_ssh"
}

resource "aws_security_group_rule" "ansible_public" {
  type              = "ingress"
  from_port         = 8080
  to_port           = 8080
  protocol          = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.allow_ssh.sg_id
}