resource "aws_s3_bucket" "payments_data" {
  bucket = "accesspay-demo-statements"
}

resource "aws_s3_bucket_public_access_block" "payments_data_block" {
  bucket                  = aws_s3_bucket.payments_data.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "payments_data_versioning" {
  bucket = aws_s3_bucket.payments_data.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "payments_data_encryption" {
  bucket = aws_s3_bucket.payments_data.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = "alias/accesspay-payments-key"
    }
  }
}
