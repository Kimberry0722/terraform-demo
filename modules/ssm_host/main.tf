module "iam" {
  source                = "./iam"
  iam_role_name         = "${var.prefix}-ssm-role"
  instance_profile_name = "${var.prefix}-ssm-profile"
  tags                  = var.tags
}

module "sg" {
  source  = "./sg"
  sg_name = "${var.prefix}-ssm-host-sg"
  vpc_id  = var.vpc_id
  tags    = var.tags
}

module "ec2" {
  source                    = "./ec2"
  instance_name             = "${var.prefix}-ssm-host"
  subnet_id                 = var.subnet_id
  vpc_security_group_ids    = [module.sg.sg_id]
  iam_instance_profile_name = module.iam.iam_instance_profile_name
  tags                      = var.tags
}