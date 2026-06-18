# Copyright © 2025 - 2026 Radiology Partners, Inc. - All Rights Reserved
# Unauthorized copying of this file, via any medium is strictly prohibited
# Proprietary and confidential

# ---------- General ----------
variable "aws_region" {
  description = "AWS region to deploy into."
  type        = string
}

variable "resource_name_prefix" {
  description = "Common prefix for all resource names (e.g. rp-stage)."
  type        = string
}

variable "common_tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}

# ---------- IPAM ----------
variable "ipv4_ipam_pool_id" {
  description = "The ID of the IPv4 IPAM pool to allocate VPC CIDRs from."
  type        = string
}

# ---------- Transit Gateway (shared via RAM from network hub) ----------
variable "transit_gateway_id" {
  description = "ID of the Transit Gateway shared from the network hub account via RAM."
  type        = string
}

# ---------- VPC 1 (shares-rs) ----------
variable "vpc_1_name" {
  description = "Name identifier for VPC 1."
  type        = string
}

variable "vpc_1_cidr" {
  description = "Explicit CIDR for VPC 1, allocated from IPAM pool."
  type        = string
}

variable "vpc_1_subnets" {
  description = "Subnet definitions for VPC 1. Key is the subnet purpose/name."
  type = map(object({
    cidr = string
    az   = string
  }))
}

# ---------- VPC 2 (radpair) ----------
variable "vpc_2_name" {
  description = "Name identifier for VPC 2."
  type        = string
}

variable "vpc_2_netmask_length" {
  description = "Netmask length for VPC 2 CIDR allocation from IPAM."
  type        = number
}

variable "vpc_2_subnets" {
  description = "Subnet definitions for VPC 2. Key is the subnet purpose/name. Use newbits/netnum for dynamic CIDR calculation."
  type = map(object({
    newbits = number # Additional bits to add to VPC prefix for this subnet
    netnum  = number # Network number within the subnet space
    az      = string
  }))
}
