resource "aws_s3_bucket" "orphan" {
  bucket = var.bucket_name
}

resource "aws_s3_bucket_versioning" "orphan" {
  bucket = aws_s3_bucket.orphan.id

  versioning_configuration {
    status = "Disabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "orphan" {
  bucket = aws_s3_bucket.orphan.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_public_access_block" "orphan" {
  bucket = aws_s3_bucket.orphan.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}
