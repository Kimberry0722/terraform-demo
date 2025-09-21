module "sg" {
  source  = "./sg"
  sg_name = "${var.prefix}-server-sg"
  vpc_id  = var.vpc_id
  ssh_allowed_sg_ids = var.ssh_allowed_sg_ids
  http_allowed_cidr_blocks        = var.http_allowed_cidr_blocks
  tags    = var.tags
}

//module "ec2" {
//  source                    = "./ec2"
//  instance_name             = "${var.prefix}-server"
//  subnet_id                 = var.subnet_id
//  vpc_security_group_ids    = [module.sg.sg_id]
//  tags                      = var.tags
//}