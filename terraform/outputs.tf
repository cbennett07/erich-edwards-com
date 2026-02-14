output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = aws_cloudfront_distribution.website.id
}

output "cloudfront_domain_name" {
  description = "CloudFront distribution domain name"
  value       = aws_cloudfront_distribution.website.domain_name
}

output "s3_bucket_name" {
  description = "S3 bucket name"
  value       = aws_s3_bucket.website.id
}

output "acm_certificate_arn" {
  description = "ARN of the ACM certificate"
  value       = aws_acm_certificate.main.arn
}

output "dns_instructions" {
  description = "Instructions for DNS setup"
  value       = <<-EOT

    ============================================
    DNS SETUP INSTRUCTIONS FOR CLOUDFLARE
    ============================================

    Add CNAME records for BOTH domains pointing to CloudFront:

    --- erichedwards.com (Cloudflare) ---

    Type: CNAME
    Name: @
    Value: ${aws_cloudfront_distribution.website.domain_name}
    Proxy: DNS only (grey cloud)

    Type: CNAME
    Name: www
    Value: ${aws_cloudfront_distribution.website.domain_name}
    Proxy: DNS only (grey cloud)

    --- erich-edwards.com (Cloudflare) ---

    Type: CNAME
    Name: @
    Value: ${aws_cloudfront_distribution.website.domain_name}
    Proxy: DNS only (grey cloud)

    Type: CNAME
    Name: www
    Value: ${aws_cloudfront_distribution.website.domain_name}
    Proxy: DNS only (grey cloud)

    ============================================
  EOT
}

output "upload_commands" {
  description = "Commands to upload files to S3"
  value       = <<-EOT

    ============================================
    UPLOAD FILES TO S3
    ============================================

    # Sync HTML files
    aws s3 sync /Users/cab/Repositories/erich-edwards-com/html/ s3://${aws_s3_bucket.website.id}/ --delete

    # Invalidate CloudFront cache (after updates)
    aws cloudfront create-invalidation --distribution-id ${aws_cloudfront_distribution.website.id} --paths "/*"

    ============================================
  EOT
}
