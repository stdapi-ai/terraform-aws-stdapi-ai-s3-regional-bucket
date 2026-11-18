# Regional S3 Bucket for Amazon Bedrock

> **stdapi.ai is discontinued.** This module receives no further development or support. The source code stays available under the AGPL-3.0-or-later. See the [release notes](https://stdapi.jgoutin.dev/roadmap/).

> ## ⚠️ DEPRECATED
> This module is **deprecated** as of `terraform-aws-stdapi-ai` v0.4.0.
>
> The functionality is now built into the main `terraform-aws-stdapi-ai` module
> via `aws_s3_regional_buckets_create = true` (default), which uses the
> per-resource `region` argument introduced in AWS provider **6.0.0**.
>
> **Use this module only if you are pinned to AWS provider < 6.0.0.**
> Otherwise, remove your `module "bedrock_bucket_..."` blocks and the
> per-region `provider "aws" { alias = ... }` declarations from your
> root configuration. See the [Migration](#migration) section below.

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

📖 **For complete deployment examples with regional buckets**, see the [Getting Started Guide](https://stdapi.jgoutin.dev/operations_getting_started/).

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

Part of **[stdapi-ai/stdapi-ai](https://github.com/stdapi-ai/terraform-aws-stdapi-ai)** - stdapi.ai Terraform module

---

## Migration

Migrate to the built-in `aws_s3_regional_buckets_create` feature (AWS provider >= 6.0) without data loss.

> **Important**: Do **not** run `terraform apply` before completing the state migration — Terraform
> would try to create duplicate buckets and fail with a `BucketAlreadyOwnedByYou` error.

1. **Update the AWS provider** to `>= 6.0.0` in your root `versions.tf`.

2. **Remove** from your root configuration:
   - All `module "bedrock_bucket_<region>"` blocks
   - The corresponding `provider "aws" { alias = "<region>"; region = "<region>" }` declarations
   - The `aws_s3_regional_buckets = merge(...)` and `aws_s3_buckets_kms_keys_arns = [...]`
     arguments from `module "stdapi_ai"`

3. **Keep** `aws_bedrock_regions = [...]` — the built-in feature reads it directly.

4. **Run `terraform state mv`** for each region (example for `us-west-2`; adapt module name and
   region identifier as needed):

   ```bash
   terraform state mv \
     'module.bedrock_bucket_us_west_2.aws_s3_bucket.main' \
     'module.stdapi_ai.aws_s3_bucket.regional["us-west-2"]'

   terraform state mv \
     'module.bedrock_bucket_us_west_2.aws_s3_bucket_public_access_block.main' \
     'module.stdapi_ai.aws_s3_bucket_public_access_block.regional["us-west-2"]'

   terraform state mv \
     'module.bedrock_bucket_us_west_2.aws_s3_bucket_versioning.main' \
     'module.stdapi_ai.aws_s3_bucket_versioning.regional["us-west-2"]'

   terraform state mv \
     'module.bedrock_bucket_us_west_2.aws_s3_bucket_lifecycle_configuration.main' \
     'module.stdapi_ai.aws_s3_bucket_lifecycle_configuration.regional["us-west-2"]'

   terraform state mv \
     'module.bedrock_bucket_us_west_2.aws_s3_bucket_server_side_encryption_configuration.main' \
     'module.stdapi_ai.aws_s3_bucket_server_side_encryption_configuration.regional["us-west-2"]'

   terraform state mv \
     'module.bedrock_bucket_us_west_2.aws_s3_bucket_policy.main' \
     'module.stdapi_ai.aws_s3_bucket_policy.regional["us-west-2"]'

   terraform state mv \
     'module.bedrock_bucket_us_west_2.module.kms_key.aws_kms_key.main[0]' \
     'module.stdapi_ai.module.regional_kms["us-west-2"].aws_kms_key.main[0]'

   terraform state mv \
     'module.bedrock_bucket_us_west_2.module.kms_key.aws_kms_alias.main[0]' \
     'module.stdapi_ai.module.regional_kms["us-west-2"].aws_kms_alias.main[0]'
   ```

   Repeat for each additional region.

5. **`terraform plan`** — should show no changes once all state is migrated.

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