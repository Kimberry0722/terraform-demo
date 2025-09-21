resource "aws_eip" "nat" {
  for_each = var.public_subnets
  domain   = "vpc"
  tags = merge(
    var.tags,
    { Name = "${var.prefix}-nat-eip-${each.key}" }
  )
}

resource "aws_nat_gateway" "this" {
  for_each      = var.public_subnets
  allocation_id = aws_eip.nat[each.key].id
  subnet_id     = var.public_subnet_ids_map[each.key]
  tags = merge(
    var.tags,
    { Name = "${var.prefix}-nat-${each.key}" }
  )
}