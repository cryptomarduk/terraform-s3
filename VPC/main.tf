resource "aws_vpc" "this" {
cidr_block = var.vpc_cidr
enable_dns_support = true
enable_dns_hostnames = true
tags = merge({
Name = var.vpc_name
}, var.tags)
}


resource "aws_internet_gateway" "this" {
vpc_id = aws_vpc.this.id
tags = merge({
Name = "${var.vpc_name}-igw"
}, var.tags)
}


resource "aws_eip" "this" {
count = var.enable_nat_gateway ? 1 : 0
tags = merge({
Name = "${var.vpc_name}-eip"
}, var.tags)
}


resource "aws_nat_gateway" "this" {
count = var.enable_nat_gateway ? 1 : 0
allocation_id = aws_eip.this[0].id
subnet_id = element(aws_subnet.public[*].id, 0)
tags = merge({
Name = "${var.vpc_name}-natgw"
}, var.tags)
depends_on = [aws_internet_gateway.this]
}


resource "aws_subnet" "public" {
for_each = var.public_subnet_cidrs


vpc_id = aws_vpc.this.id
cidr_block = each.value
availability_zone = each.key
map_public_ip_on_launch = true
tags = merge({
Name = "${var.vpc_name}-public-${each.key}"
}, var.tags)
}


resource "aws_subnet" "private" {
for_each = var.private_subnet_cidrs


vpc_id = aws_vpc.this.id
cidr_block = each.value
availability_zone = each.key
tags = merge({
Name = "${var.vpc_name}-private-${each.key}"
}, var.tags)
}


resource "aws_route_table" "public" {
vpc_id = aws_vpc.this.id


route {
cidr_block = "0.0.0.0/0"
gateway_id = aws_internet_gateway.this.id
}


tags = merge({
Name = "${var.vpc_name}-public-rt"
}, var.tags)
}


resource "aws_route_table_association" "public" {
for_each = aws_subnet.public
subnet_id = each.value.id
route_table_id = aws_route_table.public.id
}


resource "aws_route_table" "private" {
count = var.enable_nat_gateway ? 1 : 0
vpc_id = aws_vpc.this.id


route {
cidr_block = "0.0.0.0/0"
nat_gateway_id = aws_nat_gateway.this[0].id
}


tags = merge({
Name = "${var.vpc_name}-private-rt"
}, var.tags)
}


resource "aws_route_table_association" "private" {
for_each = var.enable_nat_gateway ? aws_subnet.private : {}


subnet_id = each.value.id
route_table_id = aws_route_table.private[0].id
}