output "bucket_name" {
  description = "S3 bucket name created in this region."
  value       = aws_s3_bucket.main.id
}

# For use with main module's aws_s3_regional_buckets variable
output "regional_bucket_map" {
  description = "Map entry for aws_s3_regional_buckets variable. Use with merge() to combine multiple regions."
  value = {
    (data.aws_region.current.name) = aws_s3_bucket.main.id
  }
}

output "kms_key_arn" {
  description = "KMS key used to encrypt the bucket."
  value       = module.kms_key.arn
}
