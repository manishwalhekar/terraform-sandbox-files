data "aws_vpc" "default" {
  default = true
}

resource "aws_s3_bucket" "frontend" {
  for_each = var.applications

  bucket = "${local.name_prefix}-${each.key}-frontend"

  tags = merge(
    local.common_tags,
    {
      Application = each.key
    }
  )
}
