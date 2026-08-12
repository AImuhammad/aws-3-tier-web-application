resource "aws_iam_role" "ec2" {
  name = "${local.common_name}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = local.common_tags
}

resource "aws_iam_instance_profile" "ec2" {
  name = "${local.common_name}-ec2-instance-profile"
  role = aws_iam_role.ec2.name

  tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "ec2_ssm" {
  role       = aws_iam_role.ec2.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_policy" "ec2_rds_secret" {
  name = "${local.common_name}-ec2-rds-secret-policy"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "secretsmanager:GetSecretValue"
        ]

        Resource = "arn:aws:secretsmanager:us-east-1:389083920997:secret:rds!db-e4311fee-65e8-4c04-845f-840924c8511e-sQ69nq"
      }
    ]
  })

  tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "ec2_rds_secret" {
  role       = aws_iam_role.ec2.name
  policy_arn = aws_iam_policy.ec2_rds_secret.arn
}
