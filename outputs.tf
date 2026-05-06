output "bucket_name" {
  description = "The name of the S3 bucket"
  value       = aws_s3_bucket.orphan.id
}

output "bucket_arn" {
  description = "The ARN of the S3 bucket"
  value       = aws_s3_bucket.orphan.arn
}

output "bucket_region" {
  description = "The AWS region of the S3 bucket"
  value       = aws_s3_bucket.orphan.region
}

output "bucket_domain_name" {
  description = "The bucket domain name"
  value       = aws_s3_bucket.orphan.bucket_domain_name
}
