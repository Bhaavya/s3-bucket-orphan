variable "aws_region" {
  description = "AWS region where the S3 bucket is located"
  type        = string
  default     = "us-east-2"
}

variable "bucket_name" {
  description = "Name of the S3 bucket to manage"
  type        = string
  default     = "s3-bucket-orphan"
}
