resource "aws_s3_bucket_versioning" "versioning" {
  bucket = "cim4c-groupe4-terraform-state-2026"

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {
  bucket = "cim4c-groupe4-terraform-state-2026"

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = "cim4c-groupe4-terraform-state-2026"

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}