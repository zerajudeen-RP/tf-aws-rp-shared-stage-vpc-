# Copyright © 2025 - 2026 Radiology Partners, Inc. - All Rights Reserved
# Unauthorized copying of this file, via any medium is strictly prohibited
# Proprietary and confidential

# Uncomment and configure for remote state storage
# terraform {
#   backend "s3" {
#     bucket         = "your-terraform-state-bucket"
#     key            = "stage/dual-vpc-ipam/terraform.tfstate"
#     region         = "ap-southeast-2"
#     dynamodb_table = "terraform-locks"
#     encrypt        = true
#   }
# }
