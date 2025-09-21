resource "aws_security_group" "ssm_host_sg" {
  name   = var.sg_name
  vpc_id = var.vpc_id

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
