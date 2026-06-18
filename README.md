# Dual VPC — Stage Workload Account

Deploys two VPCs with CIDRs from AWS VPC IPAM:

| VPC | Name | CIDR | Subnets |
|-----|------|------|---------|
| vpc_1 | shares-rs-vpc | `10.220.144.0/20` (explicit) | eks /22, msk /25, tgw /28, db /25 |
| vpc_2 | radpair-vpc | /22 (IPAM auto-assigns) | tgw /28, app /24 |

## Usage

```bash
terraform init
terraform plan
terraform apply
```

## File Structure

```
dual-vpc-ipam/
├── backend.tf          # Remote state (commented out)
├── main.tf             # VPC + subnet + route table resources
├── outputs.tf          # IDs and CIDRs
├── providers.tf        # AWS provider
├── terraform.tfvars    # Your values
├── variables.tf        # Input definitions
└── versions.tf         # Version constraints
```

## Subnet Layout

### VPC 1 — shares-rs (10.220.144.0/20)

| Subnet | CIDR | Size | Purpose |
|--------|------|------|---------|
| eks | 10.220.144.0/22 | 1024 IPs | EKS workloads |
| msk | 10.220.148.0/25 | 128 IPs | MSK brokers |
| tgw | 10.220.148.128/28 | 16 IPs | Transit Gateway attachment |
| db | 10.220.149.0/25 | 128 IPs | Database instances |

### VPC 2 — radpair (/22 auto-assigned)

| Subnet | Size | Purpose |
|--------|------|---------|
| tgw | /28 (16 IPs) | Transit Gateway attachment |
| app | /24 (256 IPs) | Application workloads |
