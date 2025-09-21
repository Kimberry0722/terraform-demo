
resource "aws_db_subnet_group" "mariadb" {
  name       = var.db_subnet_group_name
  subnet_ids = var.db_subnet_group_subnet_ids
  tags = merge(
    var.tags,
    { Name = var.db_subnet_group_name }
  )
}

locals {
  master_az  = "ap-southeast-1b" 
  replica_az = "ap-southeast-1a"
}

resource "aws_db_instance" "mariadb_master" {
  identifier              = "${var.db_name}-master"
  engine                  = "mariadb"
  engine_version          = "11.4.5"
  instance_class          = "db.t4g.micro"
  allocated_storage       = 20
  storage_type            = "gp2"
  db_subnet_group_name    = aws_db_subnet_group.mariadb.name
  vpc_security_group_ids  = var.vpc_security_group_ids
  publicly_accessible     = false
  username                = var.db_username
  password                = var.db_password
  multi_az                = false
  backup_retention_period = 1
  skip_final_snapshot     = true
  availability_zone       = local.master_az
  tags = merge(
    var.tags,
    { Name = "${var.db_name}-master" }
  )
}

resource "aws_db_instance" "mariadb_replica" {
  count                  = var.create_read_replica ? 1 : 0
  identifier             = "${var.db_name}-replica"
  replicate_source_db    = aws_db_instance.mariadb_master.arn
  instance_class         = "db.t4g.micro"
  db_subnet_group_name   = aws_db_subnet_group.mariadb.name
  vpc_security_group_ids = var.vpc_security_group_ids
  publicly_accessible    = false
  skip_final_snapshot    = true
  availability_zone      = local.replica_az
  tags = merge(
    var.tags,
    { Name = "${var.db_name}-replica" }
  )
}