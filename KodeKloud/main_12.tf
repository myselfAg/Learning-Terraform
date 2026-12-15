resource "aws_s3_bucket" "public-s3" {
  bucket = "xfusion-s3-185803556"

  tags = {
    Name = "my-xfusion-s3-185803556"
  }
}

resource "aws_s3_bucket_ownership_controls" "ownership-control" {
  bucket = aws_s3_bucket.public-s3.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_public_access_block" "public-access-block" {
  bucket = aws_s3_bucket.public-s3.id

  block_public_acls = false
  block_public_policy = false
  ignore_public_acls = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "bucket-acl" {
  depends_on = [ aws_s3_bucket_ownership_controls.ownership-control, aws_s3_bucket_public_access_block.public-access-block ]
  bucket = aws_s3_bucket.public-s3.id
  acl = "public-read"
}