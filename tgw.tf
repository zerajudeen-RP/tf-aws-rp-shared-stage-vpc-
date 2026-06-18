# Copyright © 2025 - 2026 Radiology Partners, Inc. - All Rights Reserved
# Unauthorized copying of this file, via any medium is strictly prohibited
# Proprietary and confidential

###############################################################################
# Transit Gateway Attachments
###############################################################################

# VPC 1 (shares-rs) — attach via TGW subnets
resource "aws_ec2_transit_gateway_vpc_attachment" "vpc_1" {
  provider = aws.main

  transit_gateway_id = var.transit_gateway_id
  vpc_id             = aws_vpc.vpc_1.id
  subnet_ids = [
    aws_subnet.vpc_1["tgw-a"].id,
    aws_subnet.vpc_1["tgw-b"].id,
    aws_subnet.vpc_1["tgw-c"].id,
  ]

  tags = merge(var.common_tags, {
    Name = "${var.resource_name_prefix}-tgwa-${var.vpc_1_name}"
  })
}

# VPC 2 (radpair) — attach via TGW subnets
resource "aws_ec2_transit_gateway_vpc_attachment" "vpc_2" {
  provider = aws.main

  transit_gateway_id = var.transit_gateway_id
  vpc_id             = aws_vpc.vpc_2.id
  subnet_ids = [
    aws_subnet.vpc_2["tgw-a"].id,
    aws_subnet.vpc_2["tgw-b"].id,
    aws_subnet.vpc_2["tgw-c"].id,
  ]

  tags = merge(var.common_tags, {
    Name = "${var.resource_name_prefix}-tgwa-${var.vpc_2_name}"
  })
}

###############################################################################
# Default route (0.0.0.0/0 → TGW) on all non-TGW subnet route tables
###############################################################################

# VPC 1 — egress route on EKS, MSK, DB subnets (not TGW subnets themselves)
locals {
  vpc_1_app_subnets = { for k, v in var.vpc_1_subnets : k => v if !startswith(k, "tgw") }
  vpc_2_app_subnets = { for k, v in var.vpc_2_subnets : k => v if !startswith(k, "tgw") }
}

resource "aws_route" "vpc_1_default_to_tgw" {
  for_each = local.vpc_1_app_subnets
  provider = aws.main

  route_table_id         = aws_route_table.vpc_1[each.key].id
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_id     = var.transit_gateway_id

  depends_on = [aws_ec2_transit_gateway_vpc_attachment.vpc_1]
}

# VPC 2 — egress route on App subnets (not TGW subnets themselves)
resource "aws_route" "vpc_2_default_to_tgw" {
  for_each = local.vpc_2_app_subnets
  provider = aws.main

  route_table_id         = aws_route_table.vpc_2[each.key].id
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_id     = var.transit_gateway_id

  depends_on = [aws_ec2_transit_gateway_vpc_attachment.vpc_2]
}
