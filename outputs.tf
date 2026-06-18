# Copyright © 2025 - 2026 Radiology Partners, Inc. - All Rights Reserved
# Unauthorized copying of this file, via any medium is strictly prohibited
# Proprietary and confidential

# ---------- VPC 1 Outputs ----------
output "vpc_1_id" {
  description = "The ID of shares-rs VPC."
  value       = aws_vpc.vpc_1.id
}

output "vpc_1_cidr_block" {
  description = "The CIDR block of shares-rs VPC."
  value       = aws_vpc.vpc_1.cidr_block
}

output "vpc_1_subnet_ids" {
  description = "Map of subnet name to subnet ID for shares-rs VPC."
  value       = { for k, v in aws_subnet.vpc_1 : k => v.id }
}

output "vpc_1_subnet_cidrs" {
  description = "Map of subnet name to CIDR block for shares-rs VPC."
  value       = { for k, v in aws_subnet.vpc_1 : k => v.cidr_block }
}

output "vpc_1_route_table_ids" {
  description = "Map of subnet name to route table ID for shares-rs VPC."
  value       = { for k, v in aws_route_table.vpc_1 : k => v.id }
}

# ---------- VPC 2 Outputs ----------
output "vpc_2_id" {
  description = "The ID of radpair VPC."
  value       = aws_vpc.vpc_2.id
}

output "vpc_2_cidr_block" {
  description = "The CIDR block of radpair VPC (assigned by IPAM)."
  value       = aws_vpc.vpc_2.cidr_block
}

output "vpc_2_subnet_ids" {
  description = "Map of subnet name to subnet ID for radpair VPC."
  value       = { for k, v in aws_subnet.vpc_2 : k => v.id }
}

output "vpc_2_subnet_cidrs" {
  description = "Map of subnet name to CIDR block for radpair VPC."
  value       = { for k, v in aws_subnet.vpc_2 : k => v.cidr_block }
}

output "vpc_2_route_table_ids" {
  description = "Map of subnet name to route table ID for radpair VPC."
  value       = { for k, v in aws_route_table.vpc_2 : k => v.id }
}

# ---------- TGW Attachment Outputs ----------
output "vpc_1_tgw_attachment_id" {
  description = "TGW attachment ID for shares-rs VPC (needed by network hub)."
  value       = aws_ec2_transit_gateway_vpc_attachment.vpc_1.id
}

output "vpc_2_tgw_attachment_id" {
  description = "TGW attachment ID for radpair VPC (needed by network hub)."
  value       = aws_ec2_transit_gateway_vpc_attachment.vpc_2.id
}
