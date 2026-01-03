output "cloudfront_url" {
  description = "CloudFront URL for the portfolio site"
  value       = aws_cloudfront_distribution.cdn.domain_name
}
