resource "aws_db_instance" "db_instance" {
  allocated_storage      = 5
  db_name                = "mydb"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  username               = "admin"
  password               = var.db_password
  parameter_group_name   = "default.mysql8.0"
  skip_final_snapshot    = true
  db_subnet_group_name   = aws_db_subnet_group.rds-subnet-group.name
  vpc_security_group_ids = [aws_security_group.rds-sg.id]


  tags = {
    Name = "DbInstance"
  }
}


resource "aws_db_subnet_group" "rds-subnet-group" {
  name       = "rds subnet group"
  subnet_ids = [aws_subnet.subnet-priv-1.id, aws_subnet.subnet-priv-2.id]
  tags = {
    Name = "Project"
  }
}

