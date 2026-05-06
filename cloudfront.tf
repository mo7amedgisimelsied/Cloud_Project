# CloudFront distribution and origin access setup.

resource "aws_cloudfront_distribution" "main" {
 enabled= true
 default_root_object = "index.html"
 is_ipv6_enabled = true
 
 # S3 origin configuration.
 origin {
   domain_name = aws_s3_bucket.main.bucket_regional_domain_name
   origin_id = aws_s3_bucket.main.id
   origin_access_control_id = aws_cloudfront_origin_access_control.access_control.id

 }

 # Distribution behavior and restrictions.
restrictions {
 geo_restriction {
   restriction_type = "none"
 } 
}

viewer_certificate {        
  cloudfront_default_certificate = true
}


 default_cache_behavior {
   allowed_methods = [ "GET", "HEAD", "OPTIONS" ]
   cached_methods = [ "HEAD", "GET" ]
   cache_policy_id = "658327ea-f89d-4fab-a63d-7e88639e58f6"
   target_origin_id = aws_s3_bucket.main.id
   viewer_protocol_policy = "redirect-to-https"


 }
}


# Origin access control for CloudFront -> S3.
resource "aws_cloudfront_origin_access_control" "access_control" {
  name = "access_control"
  origin_access_control_origin_type = "s3"
  signing_behavior = "always"
  signing_protocol = "sigv4"

}