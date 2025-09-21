resource "aws_security_group" "rds_mariadb_sg" {
  name   = var.sg_name
  vpc_id = var.vpc_id

  ingress {
    description     = "Allow MySQL/MariaDB access"
    from_port       = var.db_port
    to_port         = var.db_port
    protocol        = "tcp"
    security_groups = var.ingress_security_group_ids # only allow from ssm-host & server sg 
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.egress_cidr_blocks
  }

  tags = merge(
    var.tags,
    { Name = var.sg_name }
  )
}
