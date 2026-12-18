output "s3_bucket_id" {
  description = "The name of the bucket"
  value       = try(aws_s3_bucket.this[0].id, aws_s3_directory_bucket.this[0].bucket, null)
}

output "s3_bucket_arn" {
  description = "The ARN of the bucket"
  value       = try(aws_s3_bucket.this[0].arn, null)
}

output "s3_bucket_bucket_domain_name" {
  description = "The bucket domain name"
  value       = try(aws_s3_bucket.this[0].bucket_domain_name, null)
}

output "s3_bucket_bucket_regional_domain_name" {
  description = "The bucket region-specific domain name"
  value       = try(aws_s3_bucket.this[0].bucket_regional_domain_name, null)
}

output "s3_bucket_bucket_namespace" {
  description = "The namespace of the bucket"
  value       = try(aws_s3_bucket.this[0].bucket_namespace, null)
}

output "s3_bucket_hosted_zone_id" {
  description = "The Route 53 Hosted Zone ID"
  value       = try(aws_s3_bucket.this[0].hosted_zone_id, null)
}

output "s3_bucket_region" {
  description = "The AWS region this bucket resides in"
  value       = try(aws_s3_bucket.this[0].bucket_region, null)
}

output "s3_bucket_tags" {
  description = "Tags of the bucket"
  value       = try(aws_s3_bucket.this[0].tags, {})
}

output "s3_directory_bucket_name" {
  description = "Name of the directory bucket"
  value       = try(aws_s3_directory_bucket.this[0].bucket, null)
}

output "s3_directory_bucket_arn" {
  description = "ARN of the directory bucket"
  value       = try(aws_s3_directory_bucket.this[0].arn, null)
}

output "s3_bucket_website_endpoint" {
  description = "The website endpoint"
  value       = try(aws_s3_bucket_website_configuration.this[0].website_endpoint, null)
}

output "s3_bucket_website_domain" {
  description = "The domain of the website endpoint"
  value       = try(aws_s3_bucket_website_configuration.this[0].website_domain, null)
}

output "aws_s3_bucket_versioning_status" {
  description = "The versioning status of the bucket"
  value       = try(aws_s3_bucket_versioning.this[0].versioning_configuration[0].status, null)
}

output "s3_bucket_lifecycle_configuration_rules" {
  description = "The lifecycle rules of the bucket"
  value = try([
    for r in aws_s3_bucket_lifecycle_configuration.this[0].rule : {
      for k, v in r : k => v if k != "prefix"
    }
  ], null)
}

output "s3_bucket_policy" {
  description = "The policy of the bucket"
  value       = try(aws_s3_bucket_policy.this[0].policy, null)
}
