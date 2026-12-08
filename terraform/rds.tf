













resource "aws_db_subnet_group" "db" {
  name = "ha-webapp-db-subnet-group"


  subnet_ids = [
    aws_subnet.this["db_a"].id,
    aws_subnet.this["db_b"].id
  ]


  tags = {
    Name = "ha-webapp-db-subnet-group"
  }
}

resource "aws_db_instance" "db" {
  identifier        = "ha-webapp-db"
  engine            = "postgres"
  instance_class    = "db.t4g.micro"
  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = "webappdb"
  username = "dbadmin"
  port     = 5432

  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.db.name
  vpc_security_group_ids = [aws_security_group.db.id]

  publicly_accessible     = false
  multi_az                = false
  backup_retention_period = 1

  deletion_protection = false
  skip_final_snapshot = true

  tags = {
    Name = "ha-webapp-db"
  }
}
