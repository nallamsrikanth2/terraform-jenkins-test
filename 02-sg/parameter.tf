resource "aws_ssm_parameter" "allow_ssh" {
  name  = "/${var.project_name}/${var.environment}/allow_ssh"
  type  = "String"
  value = module.allow_ssh.sg_id
}
