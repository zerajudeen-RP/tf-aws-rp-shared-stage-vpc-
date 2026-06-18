# ---------- General ----------
aws_region           = "ap-southeast-2"
resource_name_prefix = "rp-stage"

common_tags = {
  Environment = "stage"
  ManagedBy   = "terraform"
}

# ---------- IPAM ----------
ipv4_ipam_pool_id = "ipam-pool-0aeb9a71b1f9f29c9"

# ---------- Transit Gateway (shared via RAM from network hub) ----------
transit_gateway_id = "tgw-03d86c1a2a6e30569" # Replace with your actual TGW ID from RAM share

# =============================================================================
# VPC 1 (shares-rs-vpc) — 10.220.144.0/20 (4096 IPs)
# =============================================================================
vpc_1_name = "shared-rsc-stage-vpc"
vpc_1_cidr = "10.220.144.0/20"

# Subnet layout — each type gets its full size per AZ:
#   EKS: 3 x /22 (1024 IPs each)
#   MSK: 3 x /25 (128 IPs each)
#   TGW: 3 x /28 (16 IPs each)
#   DB:  3 x /25 (128 IPs each)
# Total used: 3888 / 4096 IPs

vpc_1_subnets = {
  # --- EKS subnets (3 x /22) ---
  eks-a = {
    cidr = "10.220.144.0/22"
    az   = "ap-southeast-2a"
  }
  eks-b = {
    cidr = "10.220.148.0/22"
    az   = "ap-southeast-2b"
  }
  eks-c = {
    cidr = "10.220.152.0/22"
    az   = "ap-southeast-2c"
  }

  # --- MSK subnets (3 x /25) ---
  msk-a = {
    cidr = "10.220.156.0/25"
    az   = "ap-southeast-2a"
  }
  msk-b = {
    cidr = "10.220.156.128/25"
    az   = "ap-southeast-2b"
  }
  msk-c = {
    cidr = "10.220.157.0/25"
    az   = "ap-southeast-2c"
  }

  # --- TGW subnets (3 x /28) ---
  tgw-a = {
    cidr = "10.220.157.128/28"
    az   = "ap-southeast-2a"
  }
  tgw-b = {
    cidr = "10.220.157.144/28"
    az   = "ap-southeast-2b"
  }
  tgw-c = {
    cidr = "10.220.157.160/28"
    az   = "ap-southeast-2c"
  }

  # --- DB subnets (3 x /25) ---
  db-a = {
    cidr = "10.220.158.0/25"
    az   = "ap-southeast-2a"
  }
  db-b = {
    cidr = "10.220.158.128/25"
    az   = "ap-southeast-2b"
  }
  db-c = {
    cidr = "10.220.159.0/25"
    az   = "ap-southeast-2c"
  }
}

# =============================================================================
# VPC 2 (radpair-vpc) — /22 from IPAM (1024 IPs, auto-assigned)
# =============================================================================
vpc_2_name           = "radpair"
vpc_2_netmask_length = 22

# Subnet layout — each type gets its full size per AZ:
#   TGW: 3 x /28 (16 IPs each)
#   App: 3 x /24 (256 IPs each)
# Total used: 816 / 1024 IPs
#
# cidrsubnet(base_/22, newbits, netnum):
#   TGW /28: newbits=6 → /22+6=/28, netnums 0,1,2
#   App /24: newbits=2 → /22+2=/24, netnums 1,2,3 (skip netnum 0 to avoid TGW overlap)

vpc_2_subnets = {
  # --- TGW subnets (3 x /28) ---
  tgw-a = {
    newbits = 6  # /22 + 6 = /28
    netnum  = 0
    az      = "ap-southeast-2a"
  }
  tgw-b = {
    newbits = 6
    netnum  = 1
    az      = "ap-southeast-2b"
  }
  tgw-c = {
    newbits = 6
    netnum  = 2
    az      = "ap-southeast-2c"
  }

  # --- App subnets (3 x /24) ---
  app-a = {
    newbits = 2  # /22 + 2 = /24
    netnum  = 1  # Starts at second /24 to avoid overlap with TGW in first /24
    az      = "ap-southeast-2a"
  }
  app-b = {
    newbits = 2
    netnum  = 2
    az      = "ap-southeast-2b"
  }
  app-c = {
    newbits = 2
    netnum  = 3
    az      = "ap-southeast-2c"
  }
}