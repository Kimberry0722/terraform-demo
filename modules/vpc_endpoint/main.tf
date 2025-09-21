resource "aws_vpc_endpoint" "ssm" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.region}.ssm"
  vpc_endpoint_type = "Interface"
  subnet_ids        = var.public_subnet_ids
  security_group_ids = [aws_security_group.vpce.id]

  private_dns_enabled = true
  tags = merge(
    var.tags,
    { Name = "${var.prefix}-ssm-vpce" }
  )
}

resource "aws_vpc_endpoint" "ec2messages" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.region}.ec2messages"
  vpc_endpoint_type = "Interface"
  subnet_ids        = var.public_subnet_ids
  security_group_ids = [aws_security_group.vpce.id]

  private_dns_enabled = true
  tags = merge(
    var.tags,
    { Name = "${var.prefix}-ec2messages-vpce" }
  )
}

resource "aws_vpc_endpoint" "ssmmessages" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.region}.ssmmessages"
  vpc_endpoint_type = "Interface"
  subnet_ids        = var.public_subnet_ids
  security_group_ids = [aws_security_group.vpce.id]

  private_dns_enabled = true
  tags = merge(
    var.tags,
    { Name = "${var.prefix}-ssmmessages-vpce" }
  )
}

resource "aws_security_group" "vpce" {
  name   = "${var.prefix}-vpce-sg"
  vpc_id = var.vpc_id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    var.tags,
    { Name = "${var.prefix}-vpce-sg" }
  )
}
