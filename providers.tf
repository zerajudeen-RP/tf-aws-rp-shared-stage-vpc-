# Copyright © 2025 - 2026 Radiology Partners, Inc. - All Rights Reserved
# Unauthorized copying of this file, via any medium is strictly prohibited
# Proprietary and confidential

provider "aws" {
  region = var.aws_region
  alias  = "main"
}
