resource "aws_security_group" "server_sg" {
  name   = var.sg_name
  vpc_id = var.vpc_id

  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = var.ssh_allowed_sg_ids # only allow from ssm host
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = var.http_allowed_cidr_blocks # allow from VPC CIDR (NLB traffic)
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
