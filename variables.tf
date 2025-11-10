/*
Variables matching main module-stdapi-ai for consistency
*/

variable "name_prefix" {
  description = "Prefix to add to all created resources names. Matches main module variable. Use output from main module (module.stdapi_ai.name_prefix)."
  type        = string
  default     = "stdapiai"
}

variable "aws_s3_tmp_prefix" {
  description = "S3 prefix for temporary files that will be deleted after 1 day. Matches main module variable. Use output from main module (module.stdapi_ai.aws_s3_tmp_prefix)."
  type        = string
  default     = "tmp/"
}

variable "deletion_protection" {
  description = "If true, enable deletion protection on eligible resources. Matches main module variable. Use output from main module (module.stdapi_ai.deletion_protection)."
  type        = bool
  default     = false
}

# KMS configuration

variable "kms_key_id" {
  description = "If specified, directly use this KMS key instead of creating a dedicated one for the application."
  type        = string
  default     = null
}
