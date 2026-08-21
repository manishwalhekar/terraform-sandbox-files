output "frontend_bucket_names" {
  description = "Names of the frontend S3 buckets"

  value = {
    for app, bucket in aws_s3_bucket.frontend :
    app => bucket.bucket
  }
}

output "frontend_bucket_arns" {
  description = "ARNs of the frontend S3 buckets"

  value = {
    for app, bucket in aws_s3_bucket.frontend :
    app => bucket.arn
  }
}

output "default_vpc_id" {
  description = "ID of the default VPC"

  value = data.aws_vpc.default.id
}
