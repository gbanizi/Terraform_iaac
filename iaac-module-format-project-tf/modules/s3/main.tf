resource "aws_s3_bucket" "this" {
  bucket = "iaac-katas-s3bucket-unique-2026"
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = "Enabled"
  }
}
