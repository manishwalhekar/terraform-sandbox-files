output "frontend_buckets" {
  description = "Frontend bucket information"

  value = {
    for name, bucket in aws_s3_bucket.frontend :
    name => {
      bucket_name = bucket.bucket
      bucket_arn  = bucket.arn
    }
  }
}

output "default_vpc_id" {
  description = "ID of the default VPC"

  value = data.aws_vpc.default.id
}
