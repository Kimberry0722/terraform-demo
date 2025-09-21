output "nat_gateway_ids_map" {
  description = "Map of NAT Gateway ids per availability zone"
  value       = { for k, nat in aws_nat_gateway.this : k => nat.id }
}