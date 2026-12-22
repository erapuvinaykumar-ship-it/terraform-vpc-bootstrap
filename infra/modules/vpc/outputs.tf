output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.public_subnet.subnet_ids
}

output "private_subnet_ids" {
  value = module.private_subnet.subnet_ids
}

output "nat_gateway_id" {
  value = module.nat_gateway.nat_gateway_id
}

output "security_group_id" {
  value = module.security_group.security_group_id
}
