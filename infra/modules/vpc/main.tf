module "vpc" {
  source = "./modules/vpc"

  vpc_name = var.vpc_name
  vpc_cidr = var.vpc_cidr
}

module "public_subnet" {
  source = "./modules/public_subnet"

  vpc_id             = module.vpc.vpc_id
  subnet_cidrs       = var.public_subnets
  availability_zones = var.availability_zones
}

module "private_subnet" {
  source = "./modules/private_subnet"

  vpc_id             = module.vpc.vpc_id
  subnet_cidrs       = var.private_subnets
  availability_zones = var.availability_zones
}

module "internet_gateway" {
  source = "./modules/internet_gateway"

  vpc_id = module.vpc.vpc_id
}

module "elastic_ip" {
  source = "./modules/elastic_ip"
}

module "nat_gateway" {
  source = "./modules/nat_gateway"

  allocation_id = module.elastic_ip.allocation_id
  subnet_id     = module.public_subnet.subnet_ids[0]

  depends_on = [module.internet_gateway]
}

module "public_route_table" {
  source = "./modules/public_route_table"

  vpc_id     = module.vpc.vpc_id
  igw_id     = module.internet_gateway.igw_id
  subnet_ids = module.public_subnet.subnet_ids
}

module "private_route_table" {
  source = "./modules/private_route_table"

  vpc_id         = module.vpc.vpc_id
  nat_gateway_id = module.nat_gateway.nat_gateway_id
  subnet_ids     = module.private_subnet.subnet_ids
}

module "security_group" {
  source = "./modules/security_group"

  vpc_id = module.vpc.vpc_id
}
