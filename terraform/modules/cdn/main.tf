variable "primary_mediapackage_domain" { type = string }
variable "dr_mediapackage_endpoint_domain" { type = string }
variable "default_tags" { type = map(string) }

resource "aws_cloudfront_distribution" "cdn_4k_multi_region" {
  enabled         = true
  is_ipv6_enabled = true
  comment         = "CDN Global 4K com Multi-Region Origin Failover"
  price_class     = "PriceClass_All"

  origin {
    domain_name = var.primary_mediapackage_domain
    origin_id   = "Primary-UsEast1"
    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  origin {
    domain_name = var.dr_mediapackage_endpoint_domain
    origin_id   = "Secondary-UsWest2"
    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  origin_group {
    origin_id = "Failover-Origin-Group-4K"
    failover_criteria { status_codes = [500, 502, 503, 504, 403, 404] }
    member { origin_id = "Primary-UsEast1" }
    member { origin_id = "Secondary-UsWest2" }
  }

  default_cache_behavior {
    target_origin_id       = "Failover-Origin-Group-4K"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    compress               = true
    forwarded_values {
      query_string = true
      headers      = ["Origin", "Access-Control-Request-Headers", "Access-Control-Request-Method"]
      cookies { forward = "none" }
    }
  }

  restrictions {
  geo_restriction {
    restriction_type = "none"
  }
}
  viewer_certificate { cloudfront_default_certificate = true }
}

output "cdn_domain_name" { value = aws_cloudfront_distribution.cdn_4k_multi_region.domain_name }