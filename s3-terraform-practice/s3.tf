moved {
  from = aws_s3_bucket.practice
  to   = aws_s3_bucket.practice[0]
}

resource "aws_s3_bucket" "practice" {
  count  = var.bucket_count
  bucket = count.index == 0 ? var.bucket_name : "${var.bucket_name}-${count.index + 1}"

  tags = {
    name    = count.index == 0 ? var.bucket_name : "${var.bucket_name}-${count.index + 1}"
    purpose = "learning"
  }
}
