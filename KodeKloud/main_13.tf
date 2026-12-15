resource "aws_s3_bucket" "private-s3" {
  bucket = "datacenter-s3-475904599"
}

resource "aws_s3_bucket_ownership_controls" "ownership-control" {
  bucket = aws_s3_bucket.private-s3.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_acl" "bucket-acl" {
  depends_on = [ aws_s3_bucket.private-s3 ]
  bucket = aws_s3_bucket.private-s3.id
  acl = "private"
}