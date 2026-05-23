module "jenkins" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  name = "${local.project_final_name}-jenkins"

  ami           = data.aws_ami.ami_info.id
  instance_type = "t3.large"

  subnet_id              = local.public_subnet_id
  vpc_security_group_ids = [data.aws_ssm_parameter.allow_ssh_sg_id.value]

  create_security_group = false

  iam_instance_profile = data.aws_ssm_parameter.iam_role.value

  user_data = file("userdata.sh")

  root_block_device = {
    volume_size = 30
    volume_type = "gp3"
  }

  tags = merge(
    var.common_tags,
    {
      Name = "${local.project_final_name}-jenkins"
    }
  )
}

module "records" {
  source  = "terraform-aws-modules/route53/aws//modules/records"
  version = "~> 2.0"

  zone_name = var.domain_name

  records = [
    {
      name    = "jenkins"
      type    = "A"
      ttl     = 1
      records = [module.jenkins.public_ip]
      allow_overwrite = true
    }
  ]

}
resource "aws_eip" "jenkins_eip" {

  instance = module.jenkins.id

  domain = "vpc"

  tags = merge(
    var.common_tags,
    {
      Name = "jenkins-eip"
    }
  )
}

resource "aws_iam_role" "dlm_role" {

  name = "${local.project_final_name}-dlm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "dlm.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "dlm_policy" {

  role = aws_iam_role.dlm_role.name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSDataLifecycleManagerServiceRole"
}

resource "aws_dlm_lifecycle_policy" "snapshot_policy" {

  description = "Daily Jenkins snapshots"

  execution_role_arn = aws_iam_role.dlm_role.arn

  state = "ENABLED"

  policy_details {

    resource_types = ["VOLUME"]

    target_tags = {
      Snapshot = "true"
    }

    schedule {

      name = "daily-snapshot"

      create_rule {

        interval = 24

        interval_unit = "HOURS"

        times = ["00:00"]
      }

      retain_rule {

        count = 7
      }

      copy_tags = true
    }
  }

  tags = {
    Name = "jenkins-snapshot-policy"
  }
}