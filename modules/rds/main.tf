module "sg" {
  source                     = "./sg"
  sg_name                    = "${var.prefix}-mariadb-sg"
  vpc_id                     = var.vpc_id
  ingress_security_group_ids = var.ingress_security_group_ids
  tags                       = var.tags
}

module "rds" {
  source                     = "./rds"
  db_name                    = "${var.prefix}-mariadb"
  db_username                = var.db_username
  db_password                = var.db_password
  db_subnet_group_name       = "${var.prefix}-mariadb-subnet-group"
  db_subnet_group_subnet_ids = var.db_subnet_group_subnet_ids
  vpc_security_group_ids     = [module.sg.sg_id]
  create_read_replica        = true
  tags                       = var.tags
}