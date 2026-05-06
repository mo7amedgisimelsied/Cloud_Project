# S3 bucket and webpage object deployment.

# Core bucket resources.
resource "aws_s3_bucket" "main" {
}

resource "aws_s3_bucket_acl" "s3_bucket_acl" {
  bucket = aws_s3_bucket.main.id
  acl    = "private"
  depends_on = [aws_s3_bucket_ownership_controls.ownership_controls]
}

resource "aws_s3_bucket_ownership_controls" "ownership_controls" {
  bucket = aws_s3_bucket.main.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

# Private access configuration.
resource "aws_s3_bucket_public_access_block" "main" {
  bucket = aws_s3_bucket.main.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# IAM policy document for CloudFront-only reads.
data "aws_iam_policy_document" "main" {
  statement {
    principals {
      identifiers = [ "cloudfront.amazonaws.com" ]
      type = "Service"
    }
    condition {
      test = "StringEquals"
      values = [aws_cloudfront_distribution.main.arn]
      variable = "AWS:SourceArn"
    }
    actions = ["s3:GetObject"]
    resources = [ "${aws_s3_bucket.main.arn}/*" ]
  }
}

# applying CloudFront-only read access policy to the bucket.
resource "aws_s3_bucket_policy" "bucket_policy" {
  bucket = aws_s3_bucket.main.id
  policy = data.aws_iam_policy_document.main.json
}

# Webpage object upload.
resource "aws_s3_object" "webpage" {
  bucket = aws_s3_bucket.main.bucket
  key    = "index.html"
  source = "index.html"
  acl    = "private"
  content_type = "text/html"
}