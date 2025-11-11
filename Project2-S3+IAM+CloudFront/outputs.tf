output "bucket_url" { value = aws_s3_bucket.site.bucket_domain_name }
output "cloudfront_domain" { value = aws_cloudfront_distribution.cdn.domain_name }
