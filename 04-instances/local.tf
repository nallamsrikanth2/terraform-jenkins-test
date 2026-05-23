locals {
  public_subnet_id = element(split(",", data.aws_ssm_parameter.public_subnet_id.value), 0)
  project_final_name = "${var.project_name}-${var.environment}"

}