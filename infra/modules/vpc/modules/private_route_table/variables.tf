variable "vpc_id" {
  type = string
}

variable "nat_gateway_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}
