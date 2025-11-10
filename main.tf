data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

locals {
  # Generate bucket name matching main module pattern
  bucket_name = "${var.name_prefix}-${data.aws_region.current.name}"

  # Temporary file prefix (matches main module)
  tmp_prefix = var.aws_s3_tmp_prefix != null ? var.aws_s3_tmp_prefix : "tmp/"
}

# KMS key

module "kms_key" {
  source  = "JGoutin/kms-key/aws"
  version = "~> 1.0"

  id          = var.kms_key_id
  name_prefix = var.name_prefix
}
