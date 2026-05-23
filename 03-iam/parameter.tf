resource "aws_ssm_parameter" "iam_role" {
  name  = "/${var.project_name}/${var.environment}/iam_role"
  type  = "String"
  value = module.iam.instance_profile_name
}