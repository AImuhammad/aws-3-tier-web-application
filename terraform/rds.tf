resource "aws_db_subnet_group" "main" {
  name = "${local.common_name}-db-subnet-group"

  subnet_ids = [
    aws_subnet.private_db_az1.id,
    aws_subnet.private_db_az2.id
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-db-subnet-group"
      Tier = "Private-DB"
    }
  )
}

resource "aws_db_instance" "main" {
  identifier = "${local.common_name}-db"

  engine         = "mysql"
  engine_version = "8.0"

  instance_class = "db.t3.micro"

  allocated_storage = 20
  storage_type      = "gp3"

  db_name                     = "appdb"
  username                    = "admin"
  manage_master_user_password = true
  db_subnet_group_name        = aws_db_subnet_group.main.name
  vpc_security_group_ids = [
    aws_security_group.db.id
  ]

  publicly_accessible = false

  backup_retention_period = 7

  skip_final_snapshot = true

  deletion_protection = false

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-rds"
      Tier = "Private-DB"
    }
  )
}
