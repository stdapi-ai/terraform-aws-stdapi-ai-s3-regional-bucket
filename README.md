# Regional S3 Bucket for Amazon Bedrock

Companion Terraform module for creating regional S3 buckets required by Amazon Bedrock multimodal operations with stdapi.ai.

## Purpose

Amazon Bedrock requires region-specific S3 buckets for certain operations:
- **Multimodal input** - Processing images and documents with AI models
- **Document analysis** - Claude's vision capabilities with PDFs and images
- **Cross-region inference** - Temporary file storage in Bedrock-enabled regions

This module creates individual S3 buckets with security settings that match the main stdapi.ai module.

## Features

- **Secure by Default** - Public access blocked, TLS enforced, KMS encryption
- **Automatic Cleanup** - Lifecycle policies delete temporary files after 1 day
- **Cost Optimized** - Intelligent-Tiering storage class after 30 days
- **Versioning Enabled** - Data protection and recovery capabilities
- **Consistent Configuration** - Matches main module security settings

## Getting Started

📖 **For complete deployment examples with regional buckets**, see the [Getting Started Guide](https://stdapi.ai/operations_getting_started#example-2-production-deployment-fully-featured).

The guide includes:
- **Regional Bucket Setup**: Step-by-step configuration for multiple regions
- **Provider Configuration**: How to configure AWS providers for each region
- **Integration**: How to connect regional buckets to the main module
- **Best Practices**: When and why you need regional buckets

### Quick Example

```hcl
# See the full example in the Getting Started Guide
module "regional_bucket_us_west_2" {
  source = "stdapi-ai/stdapi-ai-s3-regional-bucket/aws"

  name_prefix         = module.stdapi_ai.name_prefix
  deletion_protection = module.stdapi_ai.deletion_protection
  aws_s3_tmp_prefix   = module.stdapi_ai.aws_s3_tmp_prefix

  providers = {
    aws = aws.us-west-2
  }
}
```

## Parent Module

Part of **[stdapi-ai/stdapi-ai](https://github.com/stdapi-ai/terraform-aws-stdapi-ai)** - stdapi.ai AWS Marketplace Terraform Module

---

# Terraform Documentation

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 5.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 5.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_kms_key"></a> [kms\_key](#module\_kms\_key) | JGoutin/kms-key/aws | ~> 1.0 |

## Resources

| Name | Type |
|------|------|
| [aws_s3_bucket.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket) | resource |
| [aws_s3_bucket_lifecycle_configuration.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_lifecycle_configuration) | resource |
| [aws_s3_bucket_policy.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_policy) | resource |
| [aws_s3_bucket_public_access_block.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_public_access_block) | resource |
| [aws_s3_bucket_server_side_encryption_configuration.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_server_side_encryption_configuration) | resource |
| [aws_s3_bucket_versioning.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_versioning) | resource |
| [aws_caller_identity.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/caller_identity) | data source |
| [aws_iam_policy_document.bucket_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_region.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/region) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_aws_s3_tmp_prefix"></a> [aws\_s3\_tmp\_prefix](#input\_aws\_s3\_tmp\_prefix) | S3 prefix for temporary files that will be deleted after 1 day. Matches main module variable. Use output from main module (module.stdapi\_ai.aws\_s3\_tmp\_prefix). | `string` | `"tmp/"` | no |
| <a name="input_deletion_protection"></a> [deletion\_protection](#input\_deletion\_protection) | If true, enable deletion protection on eligible resources. Matches main module variable. Use output from main module (module.stdapi\_ai.deletion\_protection). | `bool` | `false` | no |
| <a name="input_kms_key_id"></a> [kms\_key\_id](#input\_kms\_key\_id) | If specified, directly use this KMS key instead of creating a dedicated one for the application. | `string` | `null` | no |
| <a name="input_name_prefix"></a> [name\_prefix](#input\_name\_prefix) | Prefix to add to all created resources names. Matches main module variable. Use output from main module (module.stdapi\_ai.name\_prefix). | `string` | `"stdapiai"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_bucket_name"></a> [bucket\_name](#output\_bucket\_name) | S3 bucket name created in this region. |
| <a name="output_kms_key_arn"></a> [kms\_key\_arn](#output\_kms\_key\_arn) | KMS key used to encrypt the bucket. |
| <a name="output_regional_bucket_map"></a> [regional\_bucket\_map](#output\_regional\_bucket\_map) | Map entry for aws\_s3\_regional\_buckets variable. Use with merge() to combine multiple regions. |
<!-- END_TF_DOCS -->