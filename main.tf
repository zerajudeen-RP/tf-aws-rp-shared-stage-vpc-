# Copyright © 2025 - 2026 Radiology Partners, Inc. - All Rights Reserved
# Unauthorized copying of this file, via any medium is strictly prohibited
# Proprietary and confidential

###############################################################################
# VPC 1 — shares-rs-vpc (explicit CIDR 10.220.144.0/20 from IPAM pool)
###############################################################################
resource "aws_vpc" "vpc_1" {
  provider = aws.main

  cidr_block        = var.vpc_1_cidr
  ipv4_ipam_pool_id = var.ipv4_ipam_pool_id

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.common_tags, {
    Name = "${var.resource_name_prefix}-vpc-${var.vpc_1_name}"
  })
}

# Subnets for VPC 1 — CIDRs are explicitly defined in tfvars
resource "aws_subnet" "vpc_1" {
  for_each = var.vpc_1_subnets
  provider = aws.main

  vpc_id            = aws_vpc.vpc_1.id
  cidr_block        = each.value.cidr
  availability_zone = each.value.az

  tags = merge(var.common_tags, {
    Name = "${var.resource_name_prefix}-sub-${var.vpc_1_name}-${each.key}"
  })
}

resource "aws_route_table" "vpc_1" {
  for_each = var.vpc_1_subnets
  provider = aws.main

  vpc_id = aws_vpc.vpc_1.id

  tags = merge(var.common_tags, {
    Name = "${var.resource_name_prefix}-rt-${var.vpc_1_name}-${each.key}"
  })
}

resource "aws_route_table_association" "vpc_1" {
  for_each = var.vpc_1_subnets
  provider = aws.main

  subnet_id      = aws_subnet.vpc_1[each.key].id
  route_table_id = aws_route_table.vpc_1[each.key].id
}

###############################################################################
# VPC 2 — radpair-vpc (IPAM auto-assigns /22)
###############################################################################
resource "aws_vpc" "vpc_2" {
  provider = aws.main

  ipv4_ipam_pool_id   = var.ipv4_ipam_pool_id
  ipv4_netmask_length = var.vpc_2_netmask_length

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.common_tags, {
    Name = "${var.resource_name_prefix}-vpc-${var.vpc_2_name}"
  })
}

# Subnets for VPC 2 — CIDRs computed dynamically from VPC CIDR using cidrsubnet
resource "aws_subnet" "vpc_2" {
  for_each = var.vpc_2_subnets
  provider = aws.main

  vpc_id            = aws_vpc.vpc_2.id
  cidr_block        = cidrsubnet(aws_vpc.vpc_2.cidr_block, each.value.newbits, each.value.netnum)
  availability_zone = each.value.az

  tags = merge(var.common_tags, {
    Name = "${var.resource_name_prefix}-sub-${var.vpc_2_name}-${each.key}"
  })
}

resource "aws_route_table" "vpc_2" {
  for_each = var.vpc_2_subnets
  provider = aws.main

  vpc_id = aws_vpc.vpc_2.id

  tags = merge(var.common_tags, {
    Name = "${var.resource_name_prefix}-rt-${var.vpc_2_name}-${each.key}"
  })
}

resource "aws_route_table_association" "vpc_2" {
  for_each = var.vpc_2_subnets
  provider = aws.main

  subnet_id      = aws_subnet.vpc_2[each.key].id
  route_table_id = aws_route_table.vpc_2[each.key].id
}
